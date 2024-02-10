From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spooftooph: init at 0.5.2
Date: Sat, 10 Feb 2024 22:30:21 +0000
Message-ID: <287874.rc1485335176@nixpkgs.nixlore.dev>
In-Reply-To: <287874.patch.0ffbb2a4eee0@nixpkgs.nixlore.dev>
References: <287874@nixpkgs.nixlore.dev> <287874.patch.0ffbb2a4eee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287874#discussion_r1485335176
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spooftooph/package.nix b/pkgs/by-name/sp/spooftooph/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/spooftooph/spooftooph-${finalAttrs.version}/spooftooph-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-JH5+fHpe83NJV9AR5MXKnrwaTqz4s2BGAcczbddVNHw=";
> +  };
> +
> +  buildInputs = [
> +    bluez
> +    bluez-tools

```suggestion
```

I guess `bluez` is sufficient.
