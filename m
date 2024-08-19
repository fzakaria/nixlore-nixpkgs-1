From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Mon, 19 Aug 2024 18:10:18 +0000
Message-ID: <335867.rc1722169436@nixpkgs.nixlore.dev>
In-Reply-To: <335867.patch.6444a6440095@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev> <335867.patch.6444a6440095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#discussion_r1722169436
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -23,6 +23,9 @@ appimageTools.wrapType2 {
>        $out/share/icons/hicolor/scalable/apps/plexamp.svg
>      substituteInPlace $out/share/applications/${pname}.desktop \
>        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    source "${makeWrapper}/nix-support/setup-hook"

```suggestion
```
