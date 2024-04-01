From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badwolf: 1.2.2 -> 1.3.0
Date: Mon, 01 Apr 2024 17:22:02 +0000
Message-ID: <300739.rc1546617422@nixpkgs.nixlore.dev>
In-Reply-To: <300739.rc1546609256@nixpkgs.nixlore.dev>
References: <300739@nixpkgs.nixlore.dev> <300739.rc1546609256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300739#discussion_r1546617422
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/badwolf/default.nix b/pkgs/applications/networking/browsers/badwolf/default.nix
> @@ -1,39 +1,48 @@
> [...]
> -  version = "1.2.2";
> +  version = "1.3.0";
>  
> -  src = fetchgit {
> -    url = "git://hacktivis.me/git/badwolf.git";
> -    rev = "v${version}";
> -    hash = "sha256-HfAsq6z+1kqMAsNxJjWJx9nd2cbv0XN4KRS8cYuhOsQ=";
> +  src = fetchurl {

Indeed. What about `https://hacktivis.me/git/badwolf.git`?
