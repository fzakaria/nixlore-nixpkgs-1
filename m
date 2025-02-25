From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atkinson-hyperlegible-next: init at 2.001-unstable-2025-02-21, atkinson-hyperlegible-mono: init at 2.001-unstable-2024-11-20
Date: Tue, 25 Feb 2025 09:46:00 +0000
Message-ID: <384429.rc1969391174@nixpkgs.nixlore.dev>
In-Reply-To: <384429.patch.41fe4cfdcd0d@nixpkgs.nixlore.dev>
References: <384429@nixpkgs.nixlore.dev> <384429.patch.41fe4cfdcd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384429#discussion_r1969391174
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    install -Dm644 -t $out/share/fonts/variable fonts/variable/*
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "New (2024) second version of the Atkinson Hyperlegible fonts";
> +    homepage = "https://github.com/googlefonts/atkinson-hyperlegible-next";

This should link to the actual homepage:
```suggestion
    homepage = "https://www.brailleinstitute.org/freefont/";
```
