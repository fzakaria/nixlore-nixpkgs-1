From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nmd, nmt: init at 0.5.0
Date: Fri, 12 Jan 2024 10:12:52 +0000
Message-ID: <280467.rc1450184680@nixpkgs.nixlore.dev>
In-Reply-To: <280467.patch.86f19113c625@nixpkgs.nixlore.dev>
References: <280467@nixpkgs.nixlore.dev> <280467.patch.86f19113c625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280467#discussion_r1450184680
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-lib-nmt/package.nix b/pkgs/by-name/ni/nix-lib-nmt/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir -pv "$out"
> +    cp -rv * "$out"
> +  '';
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~rycee/nmt";
> +    description =

nit pick: given there is currently not agreed formatting, any reason for splitting lines ?
