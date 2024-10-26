From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rain-bittorrent: init at 1.12.17
Date: Sat, 26 Oct 2024 08:06:17 +0000
Message-ID: <335455.rc1817712243@nixpkgs.nixlore.dev>
In-Reply-To: <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev> <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455#discussion_r1817712243
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule {
> +  pname = "rain";
> +  version = "1.30.0";

does not match the fetch below
