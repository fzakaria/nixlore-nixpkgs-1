From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypertimer: init at 0.2.3
Date: Mon, 09 Dec 2024 02:03:32 +0000
Message-ID: <363006.rc1875173745@nixpkgs.nixlore.dev>
In-Reply-To: <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
References: <363006@nixpkgs.nixlore.dev> <363006.patch.616982e9828a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363006#discussion_r1875173745
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypertimer/package.nix b/pkgs/by-name/hy/hypertimer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    install -D -m 644 -T ./icon.png $out/share/icons/hicolor/128x128/apps/hypertimer.png
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://codeberg.org/unfa/HyperTimer";
> +    description = "A visual countdown timer designed to require minimal effort to read and provide a reliable time reference";

```suggestion
    description = "Visual countdown timer designed to require minimal effort to read and provide a reliable time reference";
```
From the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-description):

> The general requirements of a description are:
> - [ ... ]
> - Not start with definite (“The”) or indefinite (“A”/“An”) article.
