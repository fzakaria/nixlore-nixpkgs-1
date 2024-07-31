From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtimelog: unstable-2023-10-05 -> 0.12.0
Date: Wed, 31 Jul 2024 07:42:58 +0000
Message-ID: <331219.rc1698052711@nixpkgs.nixlore.dev>
In-Reply-To: <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
References: <331219@nixpkgs.nixlore.dev> <331219.patch.dd7198480710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331219#discussion_r1698052711
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
> @@ -4,14 +4,14 @@
> [...]
>    pname = "gtimelog";
> -  version = "unstable-2023-10-05";
> +  version = "0.12.0";
>    format = "setuptools";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

- https://github.com/NixOS/nixpkgs/issues/277994
