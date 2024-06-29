From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahk_x11: init at 1.0.4
Date: Sat, 29 Jun 2024 23:58:27 +0000
Message-ID: <298173.rc1660042448@nixpkgs.nixlore.dev>
In-Reply-To: <298173.patch.12fae9cc4ddd@nixpkgs.nixlore.dev>
References: <298173@nixpkgs.nixlore.dev> <298173.patch.12fae9cc4ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298173#discussion_r1660042448
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  # https://github.com/phil294/AHK_X11?tab=readme-ov-file#accessibility
> +  # I don't know how to fix it for xvfb and openbox.
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "AutoHotkey for X11";
> +    homepage = "https://phil294.github.io/AHK_X11";
> +    license = licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Plus;
```
