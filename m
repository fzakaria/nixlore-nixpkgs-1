From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Mon, 04 Dec 2023 22:10:37 +0000
Message-ID: <269469.rc1414567746@nixpkgs.nixlore.dev>
In-Reply-To: <269469.rc1413711799@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev> <269469.rc1413711799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#discussion_r1414567746
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
> @@ -151,6 +161,6 @@ stdenv.mkDerivation {
>      homepage = "https://zammad.org";
>      license = licenses.agpl3Plus;
>      platforms = [ "x86_64-linux" "aarch64-linux" ];
> -    maintainers = with maintainers; [ n0emis garbas taeer ];
> +    maintainers = with maintainers; [ n0emis garbas taeer netali ];

Done.
