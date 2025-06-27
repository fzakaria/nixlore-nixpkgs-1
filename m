From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gost: 2.12.0 -> 3.0.0
Date: Fri, 27 Jun 2025 21:59:10 +0000
Message-ID: <413856.rc2172919677@nixpkgs.nixlore.dev>
In-Reply-To: <413856.patch.1c607fa638fc@nixpkgs.nixlore.dev>
References: <413856@nixpkgs.nixlore.dev> <413856.patch.1c607fa638fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413856#discussion_r2172919677
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gost/package.nix b/pkgs/by-name/go/gost/package.nix
> @@ -8,44 +8,16 @@
> [...]
>  buildGoModule rec {
>    pname = "gost";
> -  version = "2.12.0";
> +  version = "3.0.0";
>  
>    src = fetchFromGitHub {
> -    owner = "ginuerzh";
> +    owner = "go-gost";

It's very confusing that this repo has not been properly *moved* to the new org. The old repo is still there and there is no clear indication that it moved there.

However, the original author seems to be active in the new repo as well, so looks legit.
