From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/xserver.xkb: deprecation warnings missing
Date: Thu, 01 Feb 2024 16:57:18 +0000
Message-ID: <272510.c1921778945@nixpkgs.nixlore.dev>
In-Reply-To: <272510@nixpkgs.nixlore.dev>
References: <272510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272510#issuecomment-1921778945
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see this warning as of this morning:

```
trace: warning: The option `services.xserver.xkbVariant' defined in `/nix/store/phf2gvlnv7sgi0g580zylrss8jqmjlya-source/gui.nix' has been renamed to `services.xserver.xkb.variant'.
trace: warning: The option `services.xserver.layout' defined in `/nix/store/phf2gvlnv7sgi0g580zylrss8jqmjlya-source/gui.nix' has been renamed to `services.xserver.xkb.layout'.
```
