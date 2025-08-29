-- Schema for the Memories game database

CREATE TABLE users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  avatar VARCHAR(255),
  progress JSON,
  points INT DEFAULT 0,
  achievements JSON,
  email VARCHAR(255) UNIQUE,
  phone VARCHAR(30) UNIQUE,
  is_verified BOOLEAN DEFAULT FALSE,
  referral_code VARCHAR(100),
  referred_by INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP NULL,
  is_admin BOOLEAN DEFAULT FALSE,
  is_moderator BOOLEAN DEFAULT FALSE,
  time_spent_today INT DEFAULT 0,
  time_spent_this_week INT DEFAULT 0,
  INDEX idx_users_username (username),
  INDEX idx_users_points (points),
  FOREIGN KEY (referred_by) REFERENCES users(user_id)
);

CREATE TABLE stages (
  stage_id INT AUTO_INCREMENT PRIMARY KEY,
  description TEXT,
  rules TEXT,
  type VARCHAR(50),
  points INT DEFAULT 0,
  difficulty INT DEFAULT 0,
  required_referrals INT DEFAULT 0,
  suno_api_params JSON,
  INDEX idx_stages_type (type)
);

CREATE TABLE memories (
  memory_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  stage_id INT NULL,
  type VARCHAR(20) NOT NULL,
  content TEXT,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  tags JSON,
  location JSON,
  linked_users JSON,
  suno_task_id VARCHAR(255),
  INDEX idx_memories_user (user_id),
  INDEX idx_memories_stage (stage_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (stage_id) REFERENCES stages(stage_id)
);

CREATE TABLE actions (
  action_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  stage_id INT NULL,
  action_type VARCHAR(50) NOT NULL,
  points_earned INT DEFAULT 0,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ai_request_details JSON,
  INDEX idx_actions_user (user_id),
  INDEX idx_actions_stage (stage_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (stage_id) REFERENCES stages(stage_id)
);

CREATE TABLE referrals (
  referral_id INT AUTO_INCREMENT PRIMARY KEY,
  referrer_id INT NOT NULL,
  referred_user_id INT NOT NULL,
  referral_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status ENUM('pending','accepted','rejected') DEFAULT 'pending',
  INDEX idx_referrals_referrer (referrer_id),
  INDEX idx_referrals_referred (referred_user_id),
  FOREIGN KEY (referrer_id) REFERENCES users(user_id),
  FOREIGN KEY (referred_user_id) REFERENCES users(user_id)
);

CREATE TABLE questions_answers (
  question_id INT AUTO_INCREMENT PRIMARY KEY,
  author_id INT NOT NULL,
  stage_id INT NULL,
  question_text TEXT NOT NULL,
  answer_text TEXT,
  answer_user_id INT,
  is_private BOOLEAN DEFAULT FALSE,
  target_user_id INT,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  points_awarded INT DEFAULT 0,
  ai_generated BOOLEAN DEFAULT FALSE,
  ai_generation_params JSON,
  INDEX idx_questions_author (author_id),
  INDEX idx_questions_stage (stage_id),
  FOREIGN KEY (author_id) REFERENCES users(user_id),
  FOREIGN KEY (stage_id) REFERENCES stages(stage_id),
  FOREIGN KEY (answer_user_id) REFERENCES users(user_id),
  FOREIGN KEY (target_user_id) REFERENCES users(user_id)
);

CREATE TABLE settings (
  setting_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  notification_prefs JSON,
  privacy_prefs JSON,
  time_zone VARCHAR(100),
  FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE achievements (
  achievement_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  icon VARCHAR(255),
  points_awarded INT DEFAULT 0,
  conditions JSON
);

CREATE TABLE generated_music (
  music_id INT AUTO_INCREMENT PRIMARY KEY,
  suno_task_id VARCHAR(255) NOT NULL,
  user_id INT NOT NULL,
  stage_id INT,
  memory_id INT,
  title VARCHAR(255) NOT NULL,
  lyrics TEXT,
  style VARCHAR(255),
  audio_url VARCHAR(255) NOT NULL,
  creation_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_music_user (user_id),
  INDEX idx_music_stage (stage_id),
  INDEX idx_music_memory (memory_id),
  INDEX idx_music_task (suno_task_id),
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (stage_id) REFERENCES stages(stage_id),
  FOREIGN KEY (memory_id) REFERENCES memories(memory_id)
);
