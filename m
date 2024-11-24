From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma6 lock-screen: virtual keyboard not working
Date: Sun, 24 Nov 2024 05:53:03 +0000
Message-ID: <303526.c2495828413@nixpkgs.nixlore.dev>
In-Reply-To: <303526@nixpkgs.nixlore.dev>
References: <303526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303526#issuecomment-2495828413
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on latest unstable. Still an issue, even under Wayland.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`

When I click the virtual keyboard button in the lock screen, nothing happens.
