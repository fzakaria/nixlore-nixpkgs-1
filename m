From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Tue, 19 Nov 2024 22:22:00 +0000
Message-ID: <353724.rc1849129091@nixpkgs.nixlore.dev>
In-Reply-To: <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.patch.dc3b3ca10ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1849129091
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +let
> +  pname = "apidog";
> +  version = "2.6.28";
> +  name = "${pname}-${version}";
> +
> +  zipFile = fetchzip {
> +    # url = "https://file-assets.apidog.com/download/Apidog-linux-latest.zip";

this one we can clean up now
