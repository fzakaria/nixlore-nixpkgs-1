From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limo: 1.0.11 > 1.1
Date: Fri, 24 Jan 2025 11:05:45 +0000
Message-ID: <376325.rc1928514007@nixpkgs.nixlore.dev>
In-Reply-To: <376325.patch.d2bf369b06a3@nixpkgs.nixlore.dev>
References: <376325@nixpkgs.nixlore.dev> <376325.patch.d2bf369b06a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376325#discussion_r1928514007
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -11,6 +11,7 @@
>    libcpr,
>    libloot,
>    pugixml,
> +  lz4,

nit: move this before `pugimxl` to keep the list sorted, (same in `buildInputs`)
