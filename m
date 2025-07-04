From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Fri, 04 Jul 2025 18:10:26 +0000
Message-ID: <420832.rc2185880213@nixpkgs.nixlore.dev>
In-Reply-To: <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev> <420832.patch.573183beccc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#discussion_r2185880213
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    chmod +w ..
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -Dm755 ../mfaktc $out/bin

Ah, another one
```suggestion
    install -Dm755 ../mfaktc -t $out/bin
```
And i'm done :sweat_smile:
