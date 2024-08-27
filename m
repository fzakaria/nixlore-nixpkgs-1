From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Tue, 27 Aug 2024 22:07:13 +0000
Message-ID: <337331.rc1733577991@nixpkgs.nixlore.dev>
In-Reply-To: <337331.rc1733570283@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev> <337331.rc1733570283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#discussion_r1733577991
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "cursor";
> +  version = "0.40.1";
> +  appKey = "230313mzl4w4u92";
> +  src = fetchurl {
> +    url = "https://download.todesktop.com/${appKey}/cursor-0.40.1-build-2408245thnycuzj-x86_64.AppImage";
> +    hash = "sha256-TPCJxrXFfatKDv5XrE8nqGFIE/KKi1aUZ/uUtIeIgxc=";
> +  };
> +  appimage = appimageTools.wrapType2 { inherit version pname src; };

Done.
