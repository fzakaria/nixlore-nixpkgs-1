From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] horcrux: init at unstable-2023-09-19
Date: Wed, 01 May 2024 04:58:45 +0000
Message-ID: <307856.rc1585892166@nixpkgs.nixlore.dev>
In-Reply-To: <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
References: <307856@nixpkgs.nixlore.dev> <307856.patch.12b2f372c0d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307856#discussion_r1585892166
X-GitHub-Login: afh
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

I see that horcrux has a [v0.2 release](https://github.com/jesseduffield/horcrux/releases/tag/v0.2). @AndersonTorres should the version then be?

```suggestion
  version = "0.2-unstable-2023-09-19";
```
