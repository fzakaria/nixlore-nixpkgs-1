From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Mon, 27 Nov 2023 08:15:43 +0000
Message-ID: <266868.rc1405787415@nixpkgs.nixlore.dev>
In-Reply-To: <266868.rc1405525850@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.rc1405525850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1405787415
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream/default.nix b/pkgs/development/libraries/appstream/default.nix
> @@ -69,6 +70,7 @@ stdenv.mkDerivation rec {
>      itstool
>      vala
>      gperf
> +    systemd

Fixed.
