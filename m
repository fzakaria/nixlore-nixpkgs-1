From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Fri, 01 Mar 2024 21:23:05 +0000
Message-ID: <290513.rc1509554673@nixpkgs.nixlore.dev>
In-Reply-To: <290513.rc1509500600@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.rc1509500600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1509554673
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +, fetchFromGitHub
> +, openssl
> +, pkg-config
> +, unstableGitUpdater
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "cosh";
> +  version = "unstable-2024-02-23";

this is unstableGitUpdater's fault, and will be fixed by #280501
