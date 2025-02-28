From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zoho-mail: init at 1.6.5
Date: Fri, 28 Feb 2025 09:06:23 +0000
Message-ID: <381390.rc1975059868@nixpkgs.nixlore.dev>
In-Reply-To: <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev> <381390.patch.919dbe19f4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390#discussion_r1975059868
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, dpkg
> +, ffmpeg-full
> +, glib
> +, gtk3
> +, wrapGAppsHook

```suggestion
, wrapGAppsHook3
```
Also please format with the new formatter (nixfmt-rfc-style).
