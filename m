From: "Tanja-4732" <Tanja-4732@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdf-over: init at 4.4.6
Date: Fri, 13 Jun 2025 14:36:53 +0000
Message-ID: <416443.rc2145238471@nixpkgs.nixlore.dev>
In-Reply-To: <416443.rc2145101787@nixpkgs.nixlore.dev>
References: <416443@nixpkgs.nixlore.dev> <416443.rc2145101787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416443#discussion_r2145238471
X-GitHub-Login: Tanja-4732
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf-over/package.nix b/pkgs/by-name/pd/pdf-over/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    echo oida
> +
> +    ls -alh . pdf-over-gui pdf-over-build pdf-over-gui/target pdf-over-signer pdf-over-build
> +
> +    install -Dt $out/share/pdf-over pdf-over-build/pdf-over_linux-x86_64.jar

damn; ig I'll have to look up how to do that with mvn?
