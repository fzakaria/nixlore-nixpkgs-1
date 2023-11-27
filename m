From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: run-time regression wezterm since upgrade hyprland/wlroots
Date: Mon, 27 Nov 2023 06:18:29 +0000
Message-ID: <270354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270354
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since upgrading my `nixpkgs` to https://github.com/NixOS/nixpkgs/commit/b7fa001b723f1cac1b5a12775a04cf945b8dc716, launching Wezterm now triggers error:
> running message loop: error during event_q.dispatch protocol_error=None: Resource temporarily unavailable (os error 11)

### Steps To Reproduce
Steps to reproduce the behavior:
1. update nixpkgs
2. run wezterm
3. find error

### Expected behavior
no error

### Notify maintainers
@SuperSandro2000 @mimame

### Metadata
(using nixpkgs as flake at the specified commit)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270354
