From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: 1.3.2 -> 1.4.1
Date: Sat, 28 Dec 2024 19:12:43 +0000
Message-ID: <368892.rc1898975026@nixpkgs.nixlore.dev>
In-Reply-To: <368892.patch.574fc453f287@nixpkgs.nixlore.dev>
References: <368892@nixpkgs.nixlore.dev> <368892.patch.574fc453f287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368892#discussion_r1898975026
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/justbuild/package.nix b/pkgs/by-name/ju/justbuild/package.nix
> @@ -33,23 +33,23 @@ let
> [...]
>    pname = "justbuild";
> -  version = "1.3.2";
> +  version = "1.4.1";
>  
>    src = fetchFromGitHub {
>      owner = "just-buildsystem";
>      repo = "justbuild";
>      rev = "refs/tags/v${version}";

`tag = "v${version}";`
