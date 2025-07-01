From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Tue, 01 Jul 2025 11:11:23 +0000
Message-ID: <421460.rc2177292032@nixpkgs.nixlore.dev>
In-Reply-To: <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.patch.5c66f57cf16d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2177292032
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -29,20 +28,24 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "wezterm";
> -  version = "0-unstable-2025-05-18";
> +  version = "0-unstable-2025-07-01";

Separate fixes and update into different commits
