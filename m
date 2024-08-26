From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Mon, 26 Aug 2024 20:42:16 +0000
Message-ID: <337545.rc1731802095@nixpkgs.nixlore.dev>
In-Reply-To: <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.patch.36a83a3bf1d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1731802095
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25148,6 +25148,7 @@ with pkgs;
>  
>    mastodon = callPackage ../servers/mastodon {
>      nodejs-slim = nodejs-slim_20;
> +    python3 = python310;

Why 3.10? I remember pinning specific versions is good, but why not use the current 3.12 then?
