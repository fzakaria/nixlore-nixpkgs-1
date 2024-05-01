From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Wed, 01 May 2024 10:47:53 +0000
Message-ID: <307856.rc1586166359@nixpkgs.nixlore.dev>
In-Reply-To: <307856.rc1585892166@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.rc1585892166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1586166359
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/horcrux/package.nix b/pkgs/by-name/ho/horcrux/package.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  pname = "horcrux";
> +  version = "0-unstable-2023-09-19";

There's seemingly also [0.3](https://github.com/jesseduffield/horcrux/releases/tag/v0.3), so:

```suggestion
  version = "0.3-unstable-2023-09-19";
```
