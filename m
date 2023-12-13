From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway*: move to pkgs/by-name && swayfx: wrap like sway
Date: Wed, 13 Dec 2023 21:22:16 +0000
Message-ID: <273762.rc1425898307@nixpkgs.nixlore.dev>
In-Reply-To: <273762.patch.376998128e22@nixpkgs.nixlore.dev>
References: <273762@nixpkgs.nixlore.dev> <273762.patch.376998128e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273762#discussion_r1425898307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swayfx-unwrapped/package.nix b/pkgs/by-name/sw/swayfx-unwrapped/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  isNixOS ? false,
> +  enableXWayland ? true,
> +  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
> +  trayEnabled ? systemdSupport,
> +}:
> +
> +sway-unwrapped.overrideAttrs (
> +  oldAttrs: rec {

```suggestion
sway-unwrapped.overrideAttrs (oldAttrs: rec {
```
