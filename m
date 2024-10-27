From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sview: init at 20_08
Date: Sun, 27 Oct 2024 12:56:21 +0000
Message-ID: <344922.rc1818084455@nixpkgs.nixlore.dev>
In-Reply-To: <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
References: <344922@nixpkgs.nixlore.dev> <344922.patch.b5045fb4c79d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344922#discussion_r1818084455
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/sview/package.nix b/pkgs/by-name/sv/sview/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      --replace-warn "placeholder" "$out/share/sView/fonts/";
> +    wrapProgram $out/bin/sView \
> +      --set StShare $out/share/sView \
> +      --set FONTCONFIG_FILE $out/share/sView/fonts/fonts.conf
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cross-platform solution to view 3D stereoscopic videos and images.";

```suggestion
    description = "Viewer for 3D stereoscopic videos and images";
```
