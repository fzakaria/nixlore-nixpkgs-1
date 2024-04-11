From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Thu, 11 Apr 2024 12:15:19 +0000
Message-ID: <297572.rc1560931141@nixpkgs.nixlore.dev>
In-Reply-To: <297572.patch.3cbd3952c92f@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.patch.3cbd3952c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1560931141
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    install -D $src/web-icon.png $out/share/icons/hicolor/512x512/apps/${finalAttrs.meta.mainProgram}.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A fan-made modernization of the classic visual novel Katawa Shoujo";
> +    homepage = "https://www.fhs.sh/projects"; # or https://codeberg.org/fhs/katawa-shoujo-re-engineered

```suggestion
    homepage = "https://www.fhs.sh/projects";
```
