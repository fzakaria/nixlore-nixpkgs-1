From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatbox: init at 1.11.3
Date: Tue, 18 Mar 2025 18:17:42 +0000
Message-ID: <360718.rc2001713773@nixpkgs.nixlore.dev>
In-Reply-To: <360718.patch.971b5999fa13@nixpkgs.nixlore.dev>
References: <360718@nixpkgs.nixlore.dev> <360718.patch.971b5999fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360718#discussion_r2001713773
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatbox/package.nix b/pkgs/by-name/ch/chatbox/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/xyz.chatboxapp.app.png $out/share/icons/hicolor/512x512/apps/${pname}.png
> +    substituteInPlace $out/share/applications/${pname}.desktop \
> +      --replace-fail 'Exec=AppRun' 'Exec=${pname}' \
> +      --replace-fail 'Icon=xyz.chatboxapp.app' 'Icon=${pname}'
> +  '';
> +
> +  meta = {
> +    description = "Chatbox AI is an AI client application and smart assistant.";

```suggestion
    description = "AI client application and smart assistant";
```
To follow the style guide for meta.description
