From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tenki: init at 1.4.0
Date: Wed, 06 Mar 2024 11:08:45 +0000
Message-ID: <293674.rc1514277249@nixpkgs.nixlore.dev>
In-Reply-To: <293674.patch.749d82d15aed@nixpkgs.nixlore.dev>
References: <293674@nixpkgs.nixlore.dev> <293674.patch.749d82d15aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293674#discussion_r1514277249
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenki/package.nix b/pkgs/by-name/te/tenki/package.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "tenki";
> +  version = "v1.4.0";

Minor typo:
```suggestion
  version = "1.4.0";
```
