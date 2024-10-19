From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-rpc: init at 1.3.0
Date: Sat, 19 Oct 2024 12:02:08 +0000
Message-ID: <349628.rc1807302805@nixpkgs.nixlore.dev>
In-Reply-To: <349628.patch.408a0a97c02c@nixpkgs.nixlore.dev>
References: <349628@nixpkgs.nixlore.dev> <349628.patch.408a0a97c02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349628#discussion_r1807302805
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jellyfin-rpc/package.nix b/pkgs/by-name/je/jellyfin-rpc/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,

Should stdenv be included here?
