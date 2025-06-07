From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed: 2024.02.22 -> 2025.03.02
Date: Sat, 07 Jun 2025 06:04:20 +0000
Message-ID: <414637.rc2133439625@nixpkgs.nixlore.dev>
In-Reply-To: <414637.patch.10606ff13f72@nixpkgs.nixlore.dev>
References: <414637@nixpkgs.nixlore.dev> <414637.patch.10606ff13f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414637#discussion_r2133439625
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xed/package.nix b/pkgs/by-name/xe/xed/package.nix
> @@ -4,56 +4,92 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installBin obj/wkit/examples/obj/xed

installBin ? TIL!
