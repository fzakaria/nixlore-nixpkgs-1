From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycastr: init at 0.9.18
Date: Thu, 04 Jul 2024 04:29:34 +0000
Message-ID: <323232.rc1665098302@nixpkgs.nixlore.dev>
In-Reply-To: <323232.patch.413b10edb0ea@nixpkgs.nixlore.dev>
References: <323232@nixpkgs.nixlore.dev> <323232.patch.413b10edb0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323232#discussion_r1665098302
X-GitHub-Login: Aleksanaa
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

Is this a unified app (or what do you darwin people call that)?
