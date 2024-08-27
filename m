From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: init at 0.40.4
Date: Tue, 27 Aug 2024 21:56:26 +0000
Message-ID: <337331.rc1733570283@nixpkgs.nixlore.dev>
In-Reply-To: <337331.patch.7d8908a49941@nixpkgs.nixlore.dev>
References: <337331@nixpkgs.nixlore.dev> <337331.patch.7d8908a49941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337331#discussion_r1733570283
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
