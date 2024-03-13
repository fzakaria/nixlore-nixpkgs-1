From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Wed, 13 Mar 2024 08:01:08 +0000
Message-ID: <290932.rc1522704432@nixpkgs.nixlore.dev>
In-Reply-To: <290932.rc1522691327@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.rc1522691327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1522704432
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idb-companion/package.nix b/pkgs/by-name/id/idb-companion/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r ./* $out/bin/
> +    ln -s $out/bin/bin/idb_companion $out/bin/idb_companion
> +
> +    runHook postInstall
> +  '';

And just doing `cp -r . $out/` ?
