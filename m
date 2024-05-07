From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.customtkinter: init at 5.2.2
Date: Tue, 07 May 2024 13:00:42 +0000
Message-ID: <306344.rc1592442957@nixpkgs.nixlore.dev>
In-Reply-To: <306344.patch.b2cf9595f94b@nixpkgs.nixlore.dev>
References: <306344@nixpkgs.nixlore.dev> <306344.patch.b2cf9595f94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306344#discussion_r1592442957
X-GitHub-Login: Aleksanaa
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

Please add an explanation in the comment above.
