From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Wed, 23 Apr 2025 16:04:49 +0000
Message-ID: <401003.rc2056397953@nixpkgs.nixlore.dev>
In-Reply-To: <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.patch.708f6593378e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2056397953
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp src/snander $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Serial Nor/nAND/Eeprom programmeR (based on CH341A)";
> +    homepage = "https://github.com/Droid-MAX/SNANDer";

```suggestion
    homepage = "https://github.com/Droid-MAX/SNANDer";
    changelog = "https://github.com/Droid-MAX/SNANDer/releases";
```
