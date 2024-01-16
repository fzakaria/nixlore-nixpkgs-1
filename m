From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetfinder: init at v0.1.1
Date: Tue, 16 Jan 2024 18:35:57 +0000
Message-ID: <279165.rc1453842714@nixpkgs.nixlore.dev>
In-Reply-To: <279165.patch.fee90fca570f@nixpkgs.nixlore.dev>
References: <279165@nixpkgs.nixlore.dev> <279165.patch.fee90fca570f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279165#discussion_r1453842714
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetfinder/package.nix b/pkgs/by-name/as/assetfinder/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoPackage
> +}:
> +
> +buildGoPackage rec {
> +  pname = "assetfinder";
> +  version = "v0.1.1";

Our version should not be prefixed with `v`.

```suggestion
  version = "0.1.1";
```
