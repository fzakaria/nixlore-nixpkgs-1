From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmopolitan: 2.2 -> 4.0.2
Date: Sun, 20 Apr 2025 15:09:51 +0000
Message-ID: <400333.rc2051744827@nixpkgs.nixlore.dev>
In-Reply-To: <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev> <400333.patch.9251c4616cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333#discussion_r2051744827
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmopolitan/package.nix b/pkgs/by-name/co/cosmopolitan/package.nix
> @@ -63,17 +75,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      lib.concatStringsSep ";\n" (map (t: "rm -v ${t}") failingTests);
>  
>    installPhase = ''
>      runHook preInstall
>  
> -    mkdir -p $out/{include,lib}
> -    install o/cosmopolitan.h $out/include
> +    mkdir -p $out/lib

```suggestion
```

(can we?)
