From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capa: init 9.2.1
Date: Wed, 02 Jul 2025 16:56:00 +0000
Message-ID: <411848.rc2180554710@nixpkgs.nixlore.dev>
In-Reply-To: <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
References: <411848@nixpkgs.nixlore.dev> <411848.patch.23af6ff78b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411848#discussion_r2180554710
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capa/package.nix b/pkgs/by-name/ca/capa/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +          name = "hello-world";
> +          vendorHash = null;
> +          src = ./tests;
> +          nativeBuildInputs = [ writableTmpDirAsHomeHook ];
> +          buildPhase = ''
> +            mkdir -p $out/bin
> +            GOOS=windows GOARCH=amd64 go build -o $out/bin/hello-world.exe $src/hello-world.go
> +          '';

Implemented in latest rev.
