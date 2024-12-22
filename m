From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: migrate to by-name & 19.1 -> 19.1.1
Date: Sun, 22 Dec 2024 01:46:39 +0000
Message-ID: <362268.rc1894722843@nixpkgs.nixlore.dev>
In-Reply-To: <362268.rc1884163852@nixpkgs.nixlore.dev>
References: <362268@nixpkgs.nixlore.dev> <362268.rc1884163852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362268#discussion_r1894722843
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
> @@ -278,7 +278,7 @@ buildFHSEnv {
>        ];
>        text = ''
>          set -o errexit
> -        drv=pkgs/by-name/da/davinci-resolve/package.nix
> +        drv=pkgs/applications/video/davinci-resolve/default.nix

Yes, looks like I made a mistake during my rebase
