From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Wed, 27 Dec 2023 15:49:31 +0000
Message-ID: <276491.rc1437120002@nixpkgs.nixlore.dev>
In-Reply-To: <276491.rc1436152228@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.rc1436152228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1437120002
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  nativeBuildInputs = [ gcc ];
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    g++ main.cpp
> +    mkdir -p $out/bin
> +    mv a.out $out/bin/colstr

why the permissions though?
