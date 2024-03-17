From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport_15: init at 15.2.2, teleport_12: remove
Date: Sun, 17 Mar 2024 22:51:14 +0000
Message-ID: <285922.rc1527632996@nixpkgs.nixlore.dev>
In-Reply-To: <285922.patch.3b16464200ab@nixpkgs.nixlore.dev>
References: <285922@nixpkgs.nixlore.dev> <285922.patch.3b16464200ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285922#discussion_r1527632996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/14/default.nix b/pkgs/servers/teleport/14/default.nix
> @@ -1,5 +1,5 @@
> -{ callPackage, ... }@args:
> -callPackage ../generic.nix ({
> +{ ... }@args:

```suggestion
args:
```
