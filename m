From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:41:19 +0000
Message-ID: <354836.rc1835531705@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.b48ae9285768@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.b48ae9285768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835531705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typeid-python/default.nix b/pkgs/development/python-modules/typeid-python/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-L1t2jcUWW/vCfSPHvxZgBBguNvrtWexCRAphoQBnAFM=";
> +  };
> +
> +  pythonRelaxDeps = [
> +    # For some reason, the uuid6 shipped in nixpkgs registers as version 0.0.0.dev0, so relax the dep
> +    # since it actually is a valid version.
> +    "uuid6"
> +  ];

https://github.com/NixOS/nixpkgs/pull/354857
