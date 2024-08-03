From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlassian-bamboo: 8.2.6 -> 9.6.4
Date: Sat, 03 Aug 2024 13:29:24 +0000
Message-ID: <331922.rc1702768505@nixpkgs.nixlore.dev>
In-Reply-To: <331922.rc1702668734@nixpkgs.nixlore.dev>
References: <331922@nixpkgs.nixlore.dev> <331922.rc1702668734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331922#discussion_r1702768505
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/atlassian/bamboo.nix b/pkgs/servers/atlassian/bamboo.nix
> @@ -5,11 +5,11 @@
> [...]
>    pname = "atlassian-bamboo";
> -  version = "8.2.6";
> +  version = "9.6.4";
>  
>    src = fetchurl {
>      url = "https://product-downloads.atlassian.com/software/bamboo/downloads/atlassian-bamboo-${version}.tar.gz";
> -    sha256 = "sha256-9TYTXSdGQ7qSqvF25Bn1l5N8NbKndcO8HiJSc4NUois=";
> +    sha256 = "sha256-Gd4+rH/40s9AvJi/waEVfVwWtT0H3bSlknNV6wxGpNg=";

Thanks for noticing:) I've resolved this now.
