From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openttd: 13.4 -> 14.1
Date: Mon, 15 Apr 2024 15:32:38 +0000
Message-ID: <303969.rc1565989517@nixpkgs.nixlore.dev>
In-Reply-To: <303969.rc1564545116@nixpkgs.nixlore.dev>
References: <303969@nixpkgs.nixlore.dev> <303969.rc1564545116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303969#discussion_r1565989517
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -32,11 +32,11 @@ let
> [...]
>    pname = "openttd";
> -  version = "13.4";
> +  version = "14.0";
>  
>    src = fetchurl {
>      url = "https://cdn.openttd.org/openttd-releases/${version}/${pname}-${version}-source.tar.xz";
> -    hash = "sha256-Kh3roBv+WOIYiHn0UMP6TzgZJxq0m/NI3WZUXwQNFG8=";
> +    hash = "sha256-lvdquFiBal4wA4reBpLm6/NQufcL8Zx7SN2oRciEGLE=";

Obviously that was not my intention. I apologize, I'll be more gentle in future.
