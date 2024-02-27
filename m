From: "Syonis" <Syonis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Birdtray hard codes a default path
Date: Tue, 27 Feb 2024 06:19:58 +0000
Message-ID: <291745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291745
X-GitHub-Login: Syonis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Birdtray hard codes a default path

Steps to reproduce the behavior:
1. nix-shell -p birdtray
2. start birdtray

### Expected behavior
If you leave it as it is Birdtray tries to start Thunderbird with "/usr/bin/thunderbird"
If you change that to "thunderbird" and launch birdtray it tries to launch "home/user/thunderbird"

### Screenshots
https://github.com/NixOS/nixpkgs/assets/97046583/753473cb-addf-4a5b-a36f-1ffb1870542c
https://github.com/NixOS/nixpkgs/assets/97046583/1249ec16-e2a6-463e-822b-8763bcc8b4f4

### Notify maintainers
@Flakebi

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291745
