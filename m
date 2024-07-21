From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karla: init at 2.004
Date: Sun, 21 Jul 2024 07:03:39 +0000
Message-ID: <328766.rc1685664661@nixpkgs.nixlore.dev>
In-Reply-To: <328766.patch.7c51104112e8@nixpkgs.nixlore.dev>
References: <328766@nixpkgs.nixlore.dev> <328766.patch.7c51104112e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328766#discussion_r1685664661
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karla/package.nix b/pkgs/by-name/ka/karla/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    install -Dm444 -t $out/share/fonts/truetype fonts/ttf/*.ttf
> +    install -Dm444 -t $out/share/fonts/variable fonts/variable/*.ttf
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "An outstanding grotesque sans serif typeface family";

ℹ️ According to section ["Meta attributes" in pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
`meta.description` should not start with a definite or indefinite article:
```suggestion
    description = "Outstanding grotesque sans serif typeface family";
```
