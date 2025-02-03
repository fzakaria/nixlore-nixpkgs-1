From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotegamepad: init at 0-unstable-2025-03-27
Date: Mon, 03 Feb 2025 16:53:32 +0000
Message-ID: <378852.rc1939722246@nixpkgs.nixlore.dev>
In-Reply-To: <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
References: <378852@nixpkgs.nixlore.dev> <378852.patch.ff4d030ee096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378852#discussion_r1939722246
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remotegamepad/package.nix b/pkgs/by-name/re/remotegamepad/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    cp -r notices $out/bin
> +
> +    install -Dm644 icon.png $out/share/icons/hicolor/256x256/apps/remotegamepad.png
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
See #208242
