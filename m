From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multitail: 7.1.3 -> 7.1.5
Date: Tue, 29 Oct 2024 10:23:28 +0000
Message-ID: <350872.rc1820527021@nixpkgs.nixlore.dev>
In-Reply-To: <350872.patch.86b97417cfeb@nixpkgs.nixlore.dev>
References: <350872@nixpkgs.nixlore.dev> <350872.patch.86b97417cfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350872#discussion_r1820527021
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/multitail/default.nix b/pkgs/tools/misc/multitail/default.nix
> @@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp bin/multitail $out/bin
> +    cp multitail $out/bin/

```suggestion
    install -Dm755 multitail -t $out/bin/
```
