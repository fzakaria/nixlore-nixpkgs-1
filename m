From: "d4rkstar" <d4rkstar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuv: init at 3.0.1-beta.2405292059
Date: Tue, 18 Jun 2024 19:07:37 +0000
Message-ID: <316731.rc1644927124@nixpkgs.nixlore.dev>
In-Reply-To: <316731.rc1644450965@nixpkgs.nixlore.dev>
References: <316731@nixpkgs.nixlore.dev> <316731.rc1644450965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316731#discussion_r1644927124
X-GitHub-Login: d4rkstar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuv/package.nix b/pkgs/by-name/nu/nuv/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-X main.NuvBranch=${branch}"
> +  ];
> +
> +  # false because tests require some modifications inside nix-env
> +  doCheck = false;
> +
> +  postInstall = let
> +    nuv-bin = pkgs.symlinkJoin {

done. Let me know if it's ok for you
