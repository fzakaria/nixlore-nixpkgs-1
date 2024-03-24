From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensta: Add new package
Date: Sun, 24 Mar 2024 13:29:09 +0000
Message-ID: <298013.rc1536816995@nixpkgs.nixlore.dev>
In-Reply-To: <298013@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013#discussion_r1536816995
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11558,6 +11558,8 @@ with pkgs;
>  
>    opensp = callPackage ../tools/text/sgml/opensp { };
>  
> +  opensta = callPackage ../applications/science/electronics/opensta { };

Consider moving to `pkgs/by-name`
