From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] comictagger: init at 1.5.5
Date: Sun, 15 Oct 2023 20:15:07 +0000
Message-ID: <261218.rc1359943287@nixpkgs.nixlore.dev>
In-Reply-To: <261218.patch.ce0e07e9c9be@nixpkgs.nixlore.dev>
References: <261218@nixpkgs.nixlore.dev> <261218.patch.ce0e07e9c9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261218#discussion_r1359943287
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +
> +
> +  meta = with lib; {
> +    description = "Pure python 7-zip library";
> +    homepage = "";

A homepage would be nice to find.
