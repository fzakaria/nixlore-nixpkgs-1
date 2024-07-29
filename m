From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 29 Jul 2024 16:11:09 +0000
Message-ID: <310474.rc1695502164@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1695502164
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    cp -rf ${todesk-unwrapped}/usr/share/icons/* $out/share/icons
> +    substituteInPlace "$out/share/applications/todesk.desktop" \
> +      --replace-fail '/opt/todesk/bin/ToDesk' "$out/bin/todesk desktop"
> +    substituteInPlace "$out/share/applications/todesk.desktop" \
> +      --replace-fail '/opt/todesk/bin' "${todesk-unwrapped}/lib"
> +  '';
> +  meta = {
> +    description = "A Remote Desktop Application";

```suggestion
    description = "Remote Desktop Application";
```
