From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Sun, 20 Apr 2025 16:39:20 +0000
Message-ID: <400164.rc2051762349@nixpkgs.nixlore.dev>
In-Reply-To: <400164.patch.3218a4204f02@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev> <400164.patch.3218a4204f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#discussion_r2051762349
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -204,8 +204,8 @@ buildNpmPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "jesec";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = "flood";
> +    tag = "v${version}";

should use finalAttrs here
