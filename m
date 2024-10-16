From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] komac: format, refactor and add version check hook
Date: Wed, 16 Oct 2024 01:32:28 +0000
Message-ID: <348876.rc1802212018@nixpkgs.nixlore.dev>
In-Reply-To: <348876.patch.d1893e8cde1c@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev> <348876.patch.d1893e8cde1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876#discussion_r1802212018
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -1,22 +1,25 @@
> [...]
>  
>  let
>    version = "2.6.0";
>    src = fetchFromGitHub {
>      owner = "russellbanks";
>      repo = "Komac";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";

Agreed to many packages are applying this prefix for the revision number. Is this the recommended format?
