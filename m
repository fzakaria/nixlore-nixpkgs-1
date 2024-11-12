From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth-blahaj-theme: init at 1.0.0
Date: Tue, 12 Nov 2024 10:35:28 +0000
Message-ID: <348061.rc1837869172@nixpkgs.nixlore.dev>
In-Reply-To: <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
References: <348061@nixpkgs.nixlore.dev> <348061.patch.78d00070372b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348061#discussion_r1837869172
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix b/pkgs/by-name/pl/plymouth-blahaj-theme/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp * $out/share/plymouth/themes/blahaj
> +    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A Plymouth theme featuring IKEA's 1m soft toy shark";

```suggestion
    description = "Plymouth theme featuring IKEA's 1m soft toy shark";
```
