From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Wed, 31 Jul 2024 11:55:23 +0000
Message-ID: <329349.rc1698383766@nixpkgs.nixlore.dev>
In-Reply-To: <329349.rc1698241489@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.rc1698241489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1698383766
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,lib/aicommit2}
> +    cp -r {dist,node_modules} $out/lib/aicommit2

yes. I have tested it and the binary complained of missing libraries.
