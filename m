From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.1.1
Date: Thu, 30 Jan 2025 08:07:51 +0000
Message-ID: <368979.rc1935171106@nixpkgs.nixlore.dev>
In-Reply-To: <368979.patch.b11169ff746b@nixpkgs.nixlore.dev>
References: <368979@nixpkgs.nixlore.dev> <368979.patch.b11169ff746b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368979#discussion_r1935171106
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleonultragui/package.nix b/pkgs/by-name/ch/chameleonultragui/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    install -Dm0644 aur/chameleonultragui.desktop $out/share/applications/chameleonultragui.desktop
> +    install -Dm0644 aur/chameleonultragui.png $out/share/pixmaps/chameleonultragui.png
> +  '';
> +
> +  meta = {
> +    description = "GUI for the Chameleon Ultra/Chameleon Lite written in Flutter";
> +    homepage = "https://github.com/GameTec-live/ChameleonUltraGUI";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```
