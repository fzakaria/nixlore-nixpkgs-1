From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkttyagent not found by machinectl
Date: Thu, 01 May 2025 17:08:34 +0000
Message-ID: <403358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403358
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/9eaf61e2ff601d2849c42ec394900d1950bb63b4/pkgs/os-specific/linux/systemd/default.nix#L775

This line does not work I think, if one does not install `pkttyagent`.

I ran into this issue trying to `machinectl shell someuser@ $(which bash)`.

Ping/CC systemd maintainers @NixOS/systemd

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403358
