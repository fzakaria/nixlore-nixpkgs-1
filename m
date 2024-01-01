From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.70 -> 5.71
Date: Mon, 01 Jan 2024 19:47:16 +0000
Message-ID: <277321.rc1439076752@nixpkgs.nixlore.dev>
In-Reply-To: <277321.patch.af69d4ac9603@nixpkgs.nixlore.dev>
References: <277321@nixpkgs.nixlore.dev> <277321.patch.af69d4ac9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277321#discussion_r1439076752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    done
> +    install -Dm755 attrib/gatttool $out/bin/gatttool
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    homepage = "http://www.bluez.org/";

```suggestion
    homepage = "https://www.bluez.org/";
```
