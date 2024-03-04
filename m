From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS module request: sunshine
Date: Mon, 04 Mar 2024 17:18:59 +0000
Message-ID: <293298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293298
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Sunshine has already been packaged here in nixpkgs: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/sunshine/default.nix

But it doesn't come out of the box just by `nix run nixpkgs#sunshine`, according to https://www.reddit.com/r/NixOS/comments/19137rt/getting_sunshine_to_run/ and https://www.reddit.com/r/NixOS/comments/12bjfam/sunshine_error/ and https://discourse.nixos.org/t/sunshine-self-hosted-game-stream/25608 , at least it needs a `security.wrappers` and maybe `boot.kernelModules = [ "uinput" ];` . It would be better if we could add a NixOS module for it to make it availale just by sth. like `services.sunshine.enable` or `programs.sunshine.enable` .

CC maintainer @devusb

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293298
