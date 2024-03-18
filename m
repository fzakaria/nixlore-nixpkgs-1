From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Mon, 18 Mar 2024 21:24:59 +0000
Message-ID: <295432.rc1529299688@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1944153811@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1944153811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1529299688
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://dita-ot.org";
> +    description = "The open-source publishing engine for content authored in the Darwin Information Typing Architecture.";
> +    license = lib.licenses.asl20;
> +    mainProgram = "dita";
> +    platforms = lib.platforms.all;

Given that this package is not built from source, there should be a [source provenance](https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance) attribute.
