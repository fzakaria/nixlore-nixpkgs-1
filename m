From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: init at 1.3.1
Date: Fri, 23 May 2025 08:27:12 +0000
Message-ID: <405710.rc2104092258@nixpkgs.nixlore.dev>
In-Reply-To: <405710.patch.bcecded9ec6f@nixpkgs.nixlore.dev>
References: <405710@nixpkgs.nixlore.dev> <405710.patch.bcecded9ec6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405710#discussion_r2104092258
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgdboop/package.nix b/pkgs/by-name/sg/sgdboop/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    rm -r "$out/share/metainfo"
> +  '';
> +
> +  nativeBuildInputs = [
> +    pkg-config

```suggestion
    pkg-config
    wrapGAppsHook3
```
I guess
