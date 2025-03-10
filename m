From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badgemagic-rs: init at 0-unstable-2024-08-01
Date: Mon, 10 Mar 2025 16:11:41 +0000
Message-ID: <369134.rc1987612591@nixpkgs.nixlore.dev>
In-Reply-To: <369134.patch.3aa53a417b9b@nixpkgs.nixlore.dev>
References: <369134@nixpkgs.nixlore.dev> <369134.patch.3aa53a417b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369134#discussion_r1987612591
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    dbus
> +    udev
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.AppKit
> +    darwin.apple_sdk.frameworks.CoreGraphics
> +    darwin.apple_sdk.frameworks.Foundation

```suggestion
```
Not required
