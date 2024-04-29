From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] metacubexd: init at 1.140.0
Date: Mon, 29 Apr 2024 17:28:52 +0000
Message-ID: <297721.rc1583451900@nixpkgs.nixlore.dev>
In-Reply-To: <297721.patch.f5623f258701@nixpkgs.nixlore.dev>
References: <297721@nixpkgs.nixlore.dev> <297721.patch.f5623f258701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297721#discussion_r1583451900
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metacubexd/package.nix b/pkgs/by-name/me/metacubexd/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    mkdir -p $out
> +    cp -r ./* $out
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

Won't work in this situation?
