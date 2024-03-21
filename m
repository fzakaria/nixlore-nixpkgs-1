From: "dartheian" <dartheian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Thu, 21 Mar 2024 08:53:54 +0000
Message-ID: <296866.c2011667612@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2011667612
X-GitHub-Login: dartheian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the same is still happening with xfce:
```bash
error: The option `programs.gnupg.agent.pinentryPackage' is defined multiple times while it's expected to be unique.
Definition values:
- In `/nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/nixos/modules/services/x11/desktop-managers/xfce.nix': <derivation pinentry-gtk2-1.2.1>
- In `/nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source/nixos/modules/services/x11/xserver.nix': <derivation pinentry-gnome3-1.2.1>
Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
Will this PR fix the problem?
