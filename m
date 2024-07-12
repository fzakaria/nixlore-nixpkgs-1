From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use sudo inside distrobox
Date: Fri, 12 Jul 2024 01:50:26 +0000
Message-ID: <325067.c2224271543@nixpkgs.nixlore.dev>
In-Reply-To: <325067@nixpkgs.nixlore.dev>
References: <325067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325067#issuecomment-2224271543
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same thing in an Ubuntu 24.04 container I made with distrobox some time ago, after upgrading NixOS to 24.05.

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.2472.c0d0be00d4ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/home/jeaye/.nix-defexpr/channels/nixpkgs`
```

Any luck, @gaykitty?
