From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mymake: init at 2.3.6
Date: Mon, 07 Apr 2025 22:12:40 +0000
Message-ID: <396582.rc2032081458@nixpkgs.nixlore.dev>
In-Reply-To: <396582.patch.e8f196e4f04e@nixpkgs.nixlore.dev>
References: <396582@nixpkgs.nixlore.dev> <396582.patch.e8f196e4f04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396582#discussion_r2032081458
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mymake/package.nix b/pkgs/by-name/my/mymake/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 mm $out/bin/mm
> +
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
