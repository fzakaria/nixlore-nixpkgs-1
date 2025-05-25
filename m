From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jami: 20241031.0 -> 20250523.0
Date: Sun, 25 May 2025 10:25:31 +0000
Message-ID: <399234.rc2106156256@nixpkgs.nixlore.dev>
In-Reply-To: <399234@nixpkgs.nixlore.dev>
References: <399234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399234#discussion_r2106156256
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -20,15 +20,15 @@
>    enablePushNotifications ? false,
>  }:
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
>    pname = "opendht";
> -  version = "3.2.0-unstable-2025-01-05";
> +  version = "3.3.1rc2-unstable-2025-04-15";

I'm updating that to 3.4.0 in https://github.com/NixOS/nixpkgs/pull/410596
