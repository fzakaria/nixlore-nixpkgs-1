From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odds: init at 1.2
Date: Tue, 31 Dec 2024 09:30:49 +0000
Message-ID: <368180.rc1900011600@nixpkgs.nixlore.dev>
In-Reply-To: <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
References: <368180@nixpkgs.nixlore.dev> <368180.patch.be157625b60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368180#discussion_r1900011600
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odds/default.nix b/pkgs/development/ocaml-modules/odds/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    tag = version;
> +    hash = "sha256-tPDowkpsJQKCoeuXOb9zPORoudUvkRBZ3OzkH2QE2zg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cmdliner
> +  ];

This must not be propagated.
