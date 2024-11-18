From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rfeed, python312Packages.rfeed: init at 1.1.1
Date: Mon, 18 Nov 2024 13:51:10 +0000
Message-ID: <315113.rc1846624976@nixpkgs.nixlore.dev>
In-Reply-To: <315113.patch.2c9f6929847c@nixpkgs.nixlore.dev>
References: <315113@nixpkgs.nixlore.dev> <315113.patch.2c9f6929847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315113#discussion_r1846624976
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfeed/default.nix b/pkgs/development/python-modules/rfeed/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      --replace-fail distutils.core setuptools
> +  '';
> +  meta = {
> +    description = "Extensible RSS 2.0 Feed Generator written in Python.";
> +    downloadPage = "https://github.com/egorsmkv/rfeed/releases";
> +    homepage = "https://github.com/egorsmkv/rfeed";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];

New packages must have a maintainer.
