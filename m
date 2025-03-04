From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Tue, 04 Mar 2025 07:06:14 +0000
Message-ID: <379703.rc1978747881@nixpkgs.nixlore.dev>
In-Reply-To: <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev> <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#discussion_r1978747881
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rescript-language-server/package.nix b/pkgs/by-name/re/rescript-language-server/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = {
> +    description = "ReScript Language Server";
> +    homepage = "https://github.com/rescript-lang/rescript-vscode/tree/master/server";
> +    mainProgram = "rescript-language-server";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    maintainers = [ ];

Why not adding yourself to the maintainers?
