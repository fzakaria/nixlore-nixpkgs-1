From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Mon, 22 Jul 2024 20:29:39 +0000
Message-ID: <301030.rc1687106749@nixpkgs.nixlore.dev>
In-Reply-To: <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev> <301030.patch.d0f0a642eb84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#discussion_r1687106749
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +
> +    install -Dm777 ./MRIcron $out/bin/mricron
> +    install -Dm444 -t $out/share/icons/hicolor/scalable/apps/ ./Resources/mricron.svg
> +  '';
> +  desktopItems = [

```suggestion
  '';
  
  desktopItems = [
```
