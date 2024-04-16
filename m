From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embree: 3.13.5 -> 4.3.1
Date: Tue, 16 Apr 2024 17:51:54 +0000
Message-ID: <298963.rc1567747320@nixpkgs.nixlore.dev>
In-Reply-To: <298963.patch.148048ec7036@nixpkgs.nixlore.dev>
References: <298963@nixpkgs.nixlore.dev> <298963.patch.148048ec7036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298963#discussion_r1567747320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/embree/default.nix b/pkgs/development/libraries/embree/default.nix
> @@ -3,30 +3,22 @@
> [...]
>      repo = "embree";
>      rev = "v${version}";
> -    sha256 = "sha256-tfM4SGOFVBG0pQK9B/iN2xDaW3yjefnTtsoUad75m80=";
> +    sha256 = "sha256-gQPlk0bDn04s2pncF22m/OpIbzF3NXKkRCZbmxfXEY4=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
