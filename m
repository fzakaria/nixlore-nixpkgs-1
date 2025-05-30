From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scom: init at 1.0
Date: Fri, 30 May 2025 13:34:38 +0000
Message-ID: <412311.rc2115942573@nixpkgs.nixlore.dev>
In-Reply-To: <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
References: <412311@nixpkgs.nixlore.dev> <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412311#discussion_r2115942573
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scom/package.nix b/pkgs/by-name/sc/scom/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
> +
> +  postInstall = ''
> +    install -Dm755 -t $out/bin scom
> +  '';

This is probably unneeded (and probably my doing :))
