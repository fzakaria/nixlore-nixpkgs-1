From: "edman" <edman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Set an rtpFilePath on tmuxPlugins.weather
Date: Fri, 12 Jan 2024 20:21:39 +0000
Message-ID: <280573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280573
X-GitHub-Login: edman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default RTP file becomes `weather.tmux`, which does not exist. Set it to `tmux-weather.tmux` instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/280573
base-commit: 70bdadeb94ffc8806c0570eb5c2695ad29f0e421
