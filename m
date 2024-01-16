From: "coonce" <coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nagios: use correct CGI cfg when web enabled
Date: Tue, 16 Jan 2024 02:29:43 +0000
Message-ID: <281255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281255
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix issue where main_config_file is set to null in nagios.cgi.conf if `enableWebInterface = true` and mainConfigFile is auto-generated. Also, enable php since the web root of nagios uses index.php.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/281255
base-commit: b551f4c7d8d50b489660571ea45b5727fccb1bd0
