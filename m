From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qwerty-fr: init at 0.7.3
Date: Fri, 05 Jul 2024 08:57:47 +0000
Message-ID: <313260.rc1666540520@nixpkgs.nixlore.dev>
In-Reply-To: <313260.patch.bf0c89562b79@nixpkgs.nixlore.dev>
References: <313260@nixpkgs.nixlore.dev> <313260.patch.bf0c89562b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313260#discussion_r1666540520
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwerty-fr/package.nix b/pkgs/by-name/qw/qwerty-fr/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r * $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Qwerty keyboard layout with French accents";

```suggestion
    description = "Qwerty keyboard layout with French accents";
    changelog = "https://github.com/qwerty-fr/qwerty-fr/blob/v${finalAttrs.version}/linux/debian/changelog";
```
