From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Sat, 12 Jul 2025 14:07:51 +0000
Message-ID: <421200.rc2202684252@nixpkgs.nixlore.dev>
In-Reply-To: <421200.rc2201451310@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.rc2201451310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2202684252
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  doInstallCheck = true;
> +
> +  versionCheckProgram = "${placeholder "out"}/bin/jib";
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    cp -r bin lib $out/

That's for Windows so I don't think it's necessary.
