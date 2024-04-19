From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Fri, 19 Apr 2024 14:42:54 +0000
Message-ID: <301204.rc1572484141@nixpkgs.nixlore.dev>
In-Reply-To: <301204.rc1550940586@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.rc1550940586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1572484141
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
> @@ -0,0 +1,118 @@
> [...]
> +      pname = "vale-style-${name}";
> +      installPhase = ''
> +        runHook preInstall
> +        install -Dm644 ${stylePath}/*.yml -t "$out/share/vale/styles/${name}"
> +        runHook postInstall
> +      '';
> +      meta = {
> +        platforms = lib.platforms.all;

Cool! I added you as a maintainer
