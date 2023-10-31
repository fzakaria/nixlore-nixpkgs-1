From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kismet: 2022-08 -> 2023-07. disable coconut.
Date: Tue, 31 Oct 2023 22:13:30 +0000
Message-ID: <262454.rc1378212378@nixpkgs.nixlore.dev>
In-Reply-To: <262454.patch.f7fa553d6ac6@nixpkgs.nixlore.dev>
References: <262454@nixpkgs.nixlore.dev> <262454.patch.f7fa553d6ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262454#discussion_r1378212378
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/kismet/default.nix b/pkgs/applications/networking/sniffers/kismet/default.nix
> @@ -87,6 +87,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    configureFlags = [
> +  "--disable-wifi-coconut"  # Until https://github.com/kismetwireless/kismet/issues/478

Minor indentation issue
