From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Sat, 03 Aug 2024 12:27:06 +0000
Message-ID: <327891.rc1702737513@nixpkgs.nixlore.dev>
In-Reply-To: <327891.patch.9ac50cec5033@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.patch.9ac50cec5033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1702737513
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    substituteInPlace systemd/udev-block-notify.service \
> +      --replace-fail '/usr/bin/udev-block-notify' "$out/bin/udev-block-notify"
> +
> +    install -D -m0644 README.md $out/share/doc/udev-block-notify/README.md
> +    install -D -m0644 README.html $out/share/doc/udev-block-notify/README.html
> +    install -D -m0644 screenshots/usb.png $out/share/doc/udev-block-notify/screenshots/usb.png
> +    install -D -m0644 screenshots/optical.png $out/share/doc/udev-block-notify/screenshots/optical.png
> +

```suggestion
```
We usually don't add those, unless they are used by the main executable
