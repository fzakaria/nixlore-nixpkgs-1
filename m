From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrupter: init at 1.0
Date: Fri, 22 Dec 2023 00:06:21 +0000
Message-ID: <268382.rc1434602685@nixpkgs.nixlore.dev>
In-Reply-To: <268382.patch.0438b1bb65ca@nixpkgs.nixlore.dev>
References: <268382@nixpkgs.nixlore.dev> <268382.patch.0438b1bb65ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268382#discussion_r1434602685
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrupter/package.nix b/pkgs/by-name/co/corrupter/package.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule, fetchFromGitHub, lib, nix-update-script }:

Generally recommended to layout these like this:
```
{ lib
, buildGoModule
, fetchFromGitHub
, nix-update-script
}:
```
