From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.textual-dev: init at 1.2.1
Date: Wed, 15 Nov 2023 05:31:28 +0000
Message-ID: <267542.rc1393660873@nixpkgs.nixlore.dev>
In-Reply-To: <267542.patch.f6df515b34b2@nixpkgs.nixlore.dev>
References: <267542@nixpkgs.nixlore.dev> <267542.patch.f6df515b34b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267542#discussion_r1393660873
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-dev/default.nix b/pkgs/development/python-modules/textual-dev/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonImportsCheck = [
> +    "textual_dev"
> +  ];
> +
> +  meta = with lib; {
> +    description = " Development tools for Textual ";
> +    homepage = "https://github.com/Textualize/textual-dev";
> +    license = licenses.mit;

There should be a maintainers tag wlth a malntainer in it.
