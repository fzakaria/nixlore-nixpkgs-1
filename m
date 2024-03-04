From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lv2lint: fix build and update to libelf
Date: Mon, 04 Mar 2024 15:34:44 +0000
Message-ID: <292904.rc1511360776@nixpkgs.nixlore.dev>
In-Reply-To: <292904.rc1510541470@nixpkgs.nixlore.dev>
References: <292904@nixpkgs.nixlore.dev> <292904.rc1510541470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292904#discussion_r1511360776
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
> @@ -1,23 +1,33 @@
> [...]
>    pname = "lv2lint";
>    version = "0.16.2";
>  
> -  src = fetchurl {
> -    url = "https://git.open-music-kontrollers.ch/lv2/${pname}/snapshot/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-sjgQVx8uGNPWcUwKzGUhChpfzXj/8D8cggVTpcHEXPQ=";
> +  src = fetchFromSourcehut {
> +    domain = "git.open-music-kontrollers.ch";

Sorry for missing this difference in your suggestion, @marsam. 🙇🏻
