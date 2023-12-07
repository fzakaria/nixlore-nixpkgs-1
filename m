From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caido: init at 0.29.2
Date: Thu, 07 Dec 2023 10:36:05 +0000
Message-ID: <270664.rc1418746010@nixpkgs.nixlore.dev>
In-Reply-To: <270664.patch.98cddee95bf2@nixpkgs.nixlore.dev>
References: <270664@nixpkgs.nixlore.dev> <270664.patch.98cddee95bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270664#discussion_r1418746010
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caido/package.nix b/pkgs/by-name/ca/caido/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    substituteInPlace $out/share/applications/caido.desktop \
> +      --replace 'Exec=AppRun' 'Exec=${pname}'
> +    install -m 444 -D ${appimageContents}/caido.png \
> +      $out/share/icons/hicolor/512x512/apps/caido.png
> +  '';
> +
> +  meta = with lib; {
> +    description = "A lightweight web security auditing toolkit.";

No period at the end please.

```suggestion
    description = "A lightweight web security auditing toolkit";
```
