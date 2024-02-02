From: "edman" <edman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tmuxPlugins.weather: set correct rtpFilePath
Date: Fri, 02 Feb 2024 22:42:28 +0000
Message-ID: <285909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285909
X-GitHub-Login: edman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default RTP file path becomes `weather.tmux`, which does not exist. Set it to `tmux-weather.tmux` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285909
base-commit: e92b6015881907e698782c77641aa49298330223
