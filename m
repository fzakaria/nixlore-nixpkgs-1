From: "MXfive" <MXfive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: 0-unstable-2025-06-24 -> 0-unstable-2025-07-10, fix update script
Date: Thu, 03 Jul 2025 01:30:17 +0000
Message-ID: <421460.rc2181312246@nixpkgs.nixlore.dev>
In-Reply-To: <421460.rc2179751630@nixpkgs.nixlore.dev>
References: <421460@nixpkgs.nixlore.dev> <421460.rc2179751630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421460#discussion_r2181312246
X-GitHub-Login: MXfive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -29,20 +28,18 @@
> [...]
>      fetchSubmodules = true;
> -    hash = "sha256-danJcaG4ZyMbqR+4xaVOVM7a+4Sehq5cum40iRt/HQ8=";
> +    hash = "sha256-JKdVRkcN9KvhSTmWQFIS24BaklkoAmSxL5eEu8rb2WQ=";
>    };
>  
>    postPatch =
>      ''
> -      echo ${version} > .tag

Same as above.
