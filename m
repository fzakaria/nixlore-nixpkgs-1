From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ax25ms: init at unstable-2024-04-28
Date: Thu, 02 May 2024 11:59:52 +0000
Message-ID: <307520.rc1587519328@nixpkgs.nixlore.dev>
In-Reply-To: <307520.rc1587126811@nixpkgs.nixlore.dev>
References: <307520@nixpkgs.nixlore.dev> <307520.rc1587126811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307520#discussion_r1587519328
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ax/ax25ms/package.nix b/pkgs/by-name/ax/ax25ms/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    patchShebangs scripts
> +    ./bootstrap.sh
> +  '';
> +
> +  postInstall = ''

I don't know what "package provenance" is, and I don't think this makes it easier for people to understand.
