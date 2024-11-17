From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imfile: init at 1.1.0
Date: Sun, 17 Nov 2024 17:36:54 +0000
Message-ID: <314821.rc1845546234@nixpkgs.nixlore.dev>
In-Reply-To: <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
References: <314821@nixpkgs.nixlore.dev> <314821.patch.612f0d422f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314821#discussion_r1845546234
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imfile/package.nix b/pkgs/by-name/im/imfile/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    makeWrapper ${electron_30}/bin/electron $out/bin/imfile \
> +      --add-flags $out/opt/imFile/resources/app.asar \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
> +      --set-default ELECTRON_IS_DEV 0
> +  '';
> +
> +  meta = with lib; {
> +    description = "A full-featured download manager";

```suggestion
    description = "Full-featured download manager";
```
