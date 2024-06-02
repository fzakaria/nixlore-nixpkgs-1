From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.customtkinter: init at 5.2.2
Date: Sun, 02 Jun 2024 21:34:45 +0000
Message-ID: <306344.rc1623656404@nixpkgs.nixlore.dev>
In-Reply-To: <306344.rc1592442957@nixpkgs.nixlore.dev>
References: <306344@nixpkgs.nixlore.dev> <306344.rc1592442957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306344#discussion_r1623656404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/customtkinter/default.nix b/pkgs/development/python-modules/customtkinter/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-/Y2zuvqWHJgu5gMNuoC0wuJYWGMHVrUTmG2xkRPY0gc=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools wheel ];
> +  buildInputs = [ tkinter ];
> +  propagatedBuildInputs = [ darkdetect ];
> +
> +  doCheck = false;

that's just not true https://github.com/TomSchimansky/CustomTkinter/tree/master/test

They are likely just not uploaded to pypi and we need to fetch from github to get them
