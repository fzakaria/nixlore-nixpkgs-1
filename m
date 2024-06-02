From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: init at 0.25.1
Date: Sun, 02 Jun 2024 19:35:21 +0000
Message-ID: <316452.rc1623640174@nixpkgs.nixlore.dev>
In-Reply-To: <316452.patch.cc5a80f5cddf@nixpkgs.nixlore.dev>
References: <316452@nixpkgs.nixlore.dev> <316452.patch.cc5a80f5cddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316452#discussion_r1623640174
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook preInstall
> +
> +    install -Dm755 $src $out/bin/stash
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Missing `meta.mainProgram`
