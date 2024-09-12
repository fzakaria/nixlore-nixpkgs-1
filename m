From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.net: 0-unstable-2024-04-05 -> 1.7.0
Date: Thu, 12 Sep 2024 09:42:17 +0000
Message-ID: <341191.rc1756515836@nixpkgs.nixlore.dev>
In-Reply-To: <341191.patch.9c4cbe00d820@nixpkgs.nixlore.dev>
References: <341191@nixpkgs.nixlore.dev> <341191.patch.9c4cbe00d820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341191#discussion_r1756515836
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/net.nix b/pkgs/shells/nushell/plugins/net.nix
> @@ -8,18 +8,18 @@
>    unstableGitUpdater,
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {

Did you use rec somewhere ?
