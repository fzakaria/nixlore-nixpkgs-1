From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dmgbuild: init at 1.6.2
Date: Sun, 27 Oct 2024 14:28:54 +0000
Message-ID: <351577.rc1818112417@nixpkgs.nixlore.dev>
In-Reply-To: <351577.rc1818112137@nixpkgs.nixlore.dev>
References: <351577@nixpkgs.nixlore.dev> <351577.rc1818112137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351577#discussion_r1818112417
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmgbuild/default.nix b/pkgs/development/python-modules/dmgbuild/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = {
> +    description = "MacOS command line utility to build disk images";
> +    homepage = "https://github.com/dmgbuild/dmgbuild";
> +    changelog = "https://github.com/dmgbuild/dmgbuild/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ moraxyc ];
> +    mainProgram = "dmgbuild";
> +    platform = lib.platforms.darwin;

Sorry for that
