From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Sat, 09 Nov 2024 20:16:49 +0000
Message-ID: <353724.rc1835513393@nixpkgs.nixlore.dev>
In-Reply-To: <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1835513393
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "apidog";
> +  version = "2.6.28";
> +  name = "${pname}-${version}";
> +
> +  # First fetch the zip file
> +  zipFile = fetchzip {
> +    url = "https://file-assets.apidog.com/download/Apidog-linux-latest.zip";
> +    sha256 = "sha256-8Lhyt3GkwBKBpdyd1phqDRPVsBZUwUNVpzG8UlaevwI=";

this hash no longer seems to match the latest zip you specified. would they maybe offer zips of fixed versions as well?
