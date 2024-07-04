From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycastr: init at 0.9.18
Date: Thu, 04 Jul 2024 20:19:27 +0000
Message-ID: <323232.rc1666043810@nixpkgs.nixlore.dev>
In-Reply-To: <323232.rc1665098302@nixpkgs.nixlore.dev>
References: <323232@nixpkgs.nixlore.dev> <323232.rc1665098302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323232#discussion_r1666043810
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycastr/package.nix b/pkgs/by-name/ke/keycastr/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/keycastr/keycastr";
> +    description = "KeyCastr, an open-source keystroke visualizer";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.darwin;

Darwin people got me 🤣 yes, it is an universal app, for both Intel and Apple Silicon
