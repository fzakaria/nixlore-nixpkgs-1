From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-htpc: init at 1.71.1
Date: Thu, 28 Aug 2025 21:32:48 +0000
Message-ID: <400661.rc2308601079@nixpkgs.nixlore.dev>
In-Reply-To: <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
References: <400661@nixpkgs.nixlore.dev> <400661.patch.05d1ce858b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400661#discussion_r2308601079
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +      cp usr/lib/x86_64-linux-gnu/libjpeg.so.8 $out/lib/libjpeg.so.8
> +      cp usr/lib/x86_64-linux-gnu/libpci.so.3 $out/lib/libpci.so.3
> +      cp usr/lib/x86_64-linux-gnu/libsnappy.so.1 $out/lib/libsnappy.so.1
> +      cp usr/lib/x86_64-linux-gnu/libtiff.so.5 $out/lib/libtiff.so.5
> +      cp usr/lib/x86_64-linux-gnu/libwebp.so.6 $out/lib/libwebp.so.6
> +      cp usr/lib/x86_64-linux-gnu/libxkbfile.so.1 $out/lib/libxkbfile.so.1
> +      cp usr/lib/x86_64-linux-gnu/libxslt.so.1 $out/lib/libxslt.so.1
> +      cp usr/lib/x86_64-linux-gnu/libxml2.so.2 $out/lib/libxml2.so.2

```suggestion
```
