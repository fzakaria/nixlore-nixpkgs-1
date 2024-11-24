From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Sun, 24 Nov 2024 12:43:56 +0000
Message-ID: <357976.rc1855442056@nixpkgs.nixlore.dev>
In-Reply-To: <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev> <357976.patch.f14c946931a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#discussion_r1855442056
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  postInstall = ''
> +    install -D flatpak/com.mikeasoft.pied.desktop -t $out/share/applications
> +    install -D flatpak/com.mikeasoft.pied.png -t $out/share/pixmaps
> +  '';
> +
> +  meta = {
> +    description = "Piper text-to-speech voice manager for use with Speech Dispatcher";

```suggestion
    description = "Text-to-speech voice manager for use with Speech Dispatcher";
```
