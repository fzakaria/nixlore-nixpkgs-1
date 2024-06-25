From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopeed: init at 1.5.7
Date: Tue, 25 Jun 2024 22:17:54 +0000
Message-ID: <322431.rc1653641197@nixpkgs.nixlore.dev>
In-Reply-To: <322431.rc1653581553@nixpkgs.nixlore.dev>
References: <322431@nixpkgs.nixlore.dev> <322431.rc1653581553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322431#discussion_r1653641197
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    dpkg-deb -x ${src} ./
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv usr $out

Sorry but how to proceed  from there? Could you elaborate more on the  appropriate approach
