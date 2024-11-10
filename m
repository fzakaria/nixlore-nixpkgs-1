From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apidog: init at 2.6.30
Date: Sun, 10 Nov 2024 08:33:09 +0000
Message-ID: <353724.rc1835621864@nixpkgs.nixlore.dev>
In-Reply-To: <353724.rc1835513393@nixpkgs.nixlore.dev>
References: <353724@nixpkgs.nixlore.dev> <353724.rc1835513393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353724#discussion_r1835621864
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

i've seen another package use archive.org links to pin contents at a certain point in time. i'd wonder if that could maybe pose a solution here as well, so the package wouldn't just break like a week down the line.
