From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fofax: init at 0.1.47
Date: Wed, 16 Oct 2024 09:42:37 +0000
Message-ID: <335799.rc1802755926@nixpkgs.nixlore.dev>
In-Reply-To: <335799.patch.b40d0751728d@nixpkgs.nixlore.dev>
References: <335799@nixpkgs.nixlore.dev> <335799.patch.b40d0751728d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335799#discussion_r1802755926
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fofax/package.nix b/pkgs/by-name/fo/fofax/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  modRoot = "cmd/fofax";
> +
> +  meta = {
> +    description = "FOFAX is an API cli tool for fofa.info";
> +    homepage = "https://github.com/xiecat/fofax";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ hakutaku ];

missing `mainProgram`
