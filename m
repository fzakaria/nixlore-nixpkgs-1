From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg/toolbox: does not include podman dependency
Date: Wed, 07 Aug 2024 20:39:29 +0000
Message-ID: <333078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333078
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `toolbox` tool needs podman to work at runtime. I believe this package should either pull in podman as a dependency OR this package needs a corresponding module that ensures `virtualisation.podman.enable` is true.

I could not get this package to work from a direct install.

https://github.com/NixOS/nixpkgs/blob/883180e6550c1723395a3a342f830bfc5c371f6b/pkgs/applications/virtualization/toolbox/default.nix#L24

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333078
