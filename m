From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-utils: 22.1.0 -> 24.0.1
Date: Wed, 01 Jan 2025 21:44:21 +0000
Message-ID: <361734.rc1900465211@nixpkgs.nixlore.dev>
In-Reply-To: <361734.patch.c96f616f8ed9@nixpkgs.nixlore.dev>
References: <361734@nixpkgs.nixlore.dev> <361734.patch.c96f616f8ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361734#discussion_r1900465211
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wgpu-utils/package.nix b/pkgs/by-name/wg/wgpu-utils/package.nix
> @@ -14,13 +14,13 @@
> [...]
> +  version = "23.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "gfx-rs";
>      repo = "wgpu";
> -    rev = "v${version}";
> -    hash = "sha256-Gtq0xYZoWNwW+BKVLqVVKGqc+4HjaD7NN1hlzyFP5g0=";
> +    rev = "refs/tags/wgpu-v${version}";

`tag = "wgpu-v${version}";`
