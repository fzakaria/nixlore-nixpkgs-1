From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.guillotine: package manually
Date: Wed, 31 Jul 2024 04:30:58 +0000
Message-ID: <322835.rc1697882629@nixpkgs.nixlore.dev>
In-Reply-To: <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev> <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835#discussion_r1697882629
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    cp guillotine-symbolic.svg "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
> +    cp LICENSE "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
> +    cp metadata.json "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
> +    cp README.md "$out/share/gnome-shell/extensions/guillotine@fopdoodle.net"
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Let's be a bit more consistent:

```suggestion
  meta = {
```
