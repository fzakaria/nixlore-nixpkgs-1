From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bulk-downloader-for-reddit: init at 2.6.2
Date: Wed, 29 May 2024 21:59:11 +0000
Message-ID: <315727.rc1619519638@nixpkgs.nixlore.dev>
In-Reply-To: <315727.patch.5a3d6799dc85@nixpkgs.nixlore.dev>
References: <315727@nixpkgs.nixlore.dev> <315727.patch.5a3d6799dc85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315727#discussion_r1619519638
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulk-downloader-for-reddit/package.nix b/pkgs/by-name/bu/bulk-downloader-for-reddit/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      pytest
> +      tox
> +    ];
> +  };
> +
> +  pythonImportsCheck = [ "bdfr" ];
> +
> +  meta = with lib; {

`with lib;` is antipattern. Remove it
