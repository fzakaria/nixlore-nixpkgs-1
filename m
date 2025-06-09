From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palera1n: init at 2.0.2
Date: Mon, 09 Jun 2025 06:23:27 +0000
Message-ID: <394580.rc2135107343@nixpkgs.nixlore.dev>
In-Reply-To: <394580.patch.b74b9b136335@nixpkgs.nixlore.dev>
References: <394580@nixpkgs.nixlore.dev> <394580.patch.b74b9b136335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394580#discussion_r2135107343
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +    install -m755 src/palera1n $out/bin/palera1n
> +  '';
> +
> +  meta = {
> +    description = "iOS 15.0-16.5.1 semi-tethered checkm8 jailbreak";
> +    homepage = "https://github.com/palera1n/palera1n";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.darwin ++ [
      "x86_64-linux"
      "i686-linux"
      "aarch64-linux"
      "armv7l-linux"
    ];
```
