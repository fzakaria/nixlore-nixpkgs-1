From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurea: init at 1.6.1
Date: Thu, 22 May 2025 14:29:20 +0000
Message-ID: <409768.rc2102714029@nixpkgs.nixlore.dev>
In-Reply-To: <409768.patch.858d5255ee76@nixpkgs.nixlore.dev>
References: <409768@nixpkgs.nixlore.dev> <409768.patch.858d5255ee76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409768#discussion_r2102714029
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurea/package.nix b/pkgs/by-name/au/aurea/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pkg-config
> +    wrapGAppsHook4
> +    desktop-file-utils
> +  ];
> +
> +  buildInputs = [
> +    libadwaita
> +    libsoup_3

```suggestion
    libsoup_3
    glib-networking
```

```
Traceback (most recent call last):
  File "/nix/store/h4x10rdc7smnvkr87m3hvbmfhqqdnbg2-aurea-1.6.1/share/aurea/aurea/window.py", line 342, in on_receive_bytes
    bytes = session.send_and_read_finish(result)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: g-tls-error-quark: TLS support is not available (0)
```
