From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxyman: init at 3.1.0
Date: Tue, 10 Jun 2025 16:59:59 +0000
Message-ID: <415135.rc2138379959@nixpkgs.nixlore.dev>
In-Reply-To: <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
References: <415135@nixpkgs.nixlore.dev> <415135.patch.de26efe653f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415135#discussion_r2138379959
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proxyman/package.nix b/pkgs/by-name/pr/proxyman/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +let
> +  pname = "proxyman";
> +  version = "2.25.0";
> +
> +  src = fetchurl {
> +    name = "${pname}-${version}.AppImage";
> +    url = "https://download.proxyman.com/linux/${version}/build/Proxyman-${version}.AppImage";

Done!
