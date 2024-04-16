From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.base64io: 1.0.3 -> 1.0.3-unstable-2023-10-30
Date: Tue, 16 Apr 2024 17:25:41 +0000
Message-ID: <296018.rc1567718753@nixpkgs.nixlore.dev>
In-Reply-To: <296018.patch.39d09da9cb35@nixpkgs.nixlore.dev>
References: <296018@nixpkgs.nixlore.dev> <296018.patch.39d09da9cb35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296018#discussion_r1567718753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/base64io/default.nix b/pkgs/development/python-modules/base64io/default.nix
> @@ -1,25 +1,33 @@
> [...]
> +, unstableGitUpdater
>  }:
>  
>  buildPythonPackage rec {
>    pname = "base64io";
> -  version = "1.0.3";
> +  version = "1.0.3-unstable-2023-10-30";
>    format = "setuptools";

Can we change that to pyproject = true?
