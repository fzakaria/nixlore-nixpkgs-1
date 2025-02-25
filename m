From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atkinson-hyperlegible-next: init at 2.001-unstable-2025-02-21, atkinson-hyperlegible-mono: init at 2.001-unstable-2024-11-20
Date: Tue, 25 Feb 2025 09:46:21 +0000
Message-ID: <384429.rc1969391937@nixpkgs.nixlore.dev>
In-Reply-To: <384429.r2640358892@nixpkgs.nixlore.dev>
References: <384429@nixpkgs.nixlore.dev> <384429.r2640358892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384429#discussion_r1969391937
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next-mono/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next-mono/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    install -Dm644 -t $out/share/fonts/variable fonts/variable/*
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "New (2024) monospace sibling family to Atkinson Hyperlegible Next";
> +    homepage = "https://github.com/googlefonts/atkinson-hyperlegible-next-mono";

This should link to the actual homepage:
```suggestion
    homepage = "https://www.brailleinstitute.org/freefont/";
```
