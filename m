From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] major-mono-display: init at 2.000
Date: Sun, 21 Jul 2024 07:03:45 +0000
Message-ID: <328802.rc1685664689@nixpkgs.nixlore.dev>
In-Reply-To: <328802.patch.4226b1ddf711@nixpkgs.nixlore.dev>
References: <328802@nixpkgs.nixlore.dev> <328802.patch.4226b1ddf711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328802#discussion_r1685664689
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/major-mono-display/package.nix b/pkgs/by-name/ma/major-mono-display/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    install -Dm444 -t $out/share/fonts/truetype fonts/*.ttf
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A monospaced geometric sans serif all-uppercase typeface";

ℹ️ According to section ["Meta attributes" in pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
`meta.description` should not start with a definite or indefinite article:
```suggestion
    description = "Monospaced geometric sans serif all-uppercase typeface";
```
