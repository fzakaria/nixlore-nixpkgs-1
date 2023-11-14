From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Added games/gnoll dice roller
Date: Tue, 14 Nov 2023 10:45:00 +0000
Message-ID: <266976.rc1392382498@nixpkgs.nixlore.dev>
In-Reply-To: <266976.r1729423992@nixpkgs.nixlore.dev>
References: <266976@nixpkgs.nixlore.dev> <266976.r1729423992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266976#discussion_r1392382498
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42346,4 +42346,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  gnoll = callPackage ../games/gnoll {};

There is a separate category for games, starting on line 37511, where according to the top-of-file comment the new entry is supported to go in sorted. (But it's not consistent, so it's easy to get the impression that it's just unsorted.)
