From: "Rookeur" <Rookeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mu-editor: init at 1.1.0-alpha.2
Date: Mon, 01 Jan 2024 23:58:17 +0000
Message-ID: <277443.rc1439102575@nixpkgs.nixlore.dev>
In-Reply-To: <277443.rc1439075995@nixpkgs.nixlore.dev>
References: <277443@nixpkgs.nixlore.dev> <277443.rc1439075995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277443#discussion_r1439102575
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgzero/default.nix b/pkgs/development/python-modules/pgzero/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    enum34
> +    numpy
> +    pygame
> +  ];
> +

tests related to sound are not working so i have deleted the files that contains these tests

https://github.com/lordmauve/pgzero/issues/305
