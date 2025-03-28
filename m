From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] artisan: init at 3.1.0
Date: Fri, 28 Mar 2025 02:35:40 +0000
Message-ID: <393753.rc2017826168@nixpkgs.nixlore.dev>
In-Reply-To: <393753.patch.35def808e746@nixpkgs.nixlore.dev>
References: <393753@nixpkgs.nixlore.dev> <393753.patch.35def808e746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393753#discussion_r2017826168
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  extraInstallCommands = ''
> +    install -m 444 -D ${appimageContents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
> +    install -m 444 -D ${appimageContents}/artisan.png $out/share/applications/artisan.png
> +  '';
> +
> +  meta = {
> +    description = "visual scope for coffee roasters";
> +    homepage = "https://artisan-scope.org/";

```suggestion
    homepage = "https://artisan-scope.org/";
    changelog = "https://github.com/artisan-roaster-scope/artisan/releases/tag/v${version}";
```
