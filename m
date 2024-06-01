From: "joshlupo" <joshlupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] session-desktop: file desktop exec path
Date: Sat, 01 Jun 2024 19:46:07 +0000
Message-ID: <316498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316498
X-GitHub-Login: joshlupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Session messenger installs and runs from the terminal but the desktop file for Gnome etc. was broken since it referred to a file that did not exist.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316498
base-commit: 4dd2b5f31c58533e1dd7755ef0967111cc36ef6b
