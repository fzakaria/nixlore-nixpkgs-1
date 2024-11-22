From: "nimish-ks" <nimish-ks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phase: init at 1.18.6
Date: Fri, 22 Nov 2024 07:54:47 +0000
Message-ID: <357946.rc1853428218@nixpkgs.nixlore.dev>
In-Reply-To: <357946.rc1852568067@nixpkgs.nixlore.dev>
References: <357946@nixpkgs.nixlore.dev> <357946.rc1852568067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357946#discussion_r1853428218
X-GitHub-Login: nimish-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phase/default.nix b/pkgs/development/tools/phase/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  buildInputs = runtimeDeps;
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    unzip $src
> +    runHook postUnpack
> +  '';

removed.
