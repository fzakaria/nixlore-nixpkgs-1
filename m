From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput-three-finger-drag: init at 0.1
Date: Fri, 06 Dec 2024 20:43:42 +0000
Message-ID: <362559.rc1873968320@nixpkgs.nixlore.dev>
In-Reply-To: <362559.patch.12e542063d69@nixpkgs.nixlore.dev>
References: <362559@nixpkgs.nixlore.dev> <362559.patch.12e542063d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362559#discussion_r1873968320
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libinput-three-finger-drag/package.nix b/pkgs/by-name/li/libinput-three-finger-drag/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/libinput-three-finger-drag" \
> +      --prefix PATH : "${lib.makeBinPath [ libinput ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = " Three-finger-drag support for libinput.";

```suggestion
    description = "Three-finger-drag support for libinput";
```
