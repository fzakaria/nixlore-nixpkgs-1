From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyjj: init at 0.3.1
Date: Tue, 20 Aug 2024 17:16:59 +0000
Message-ID: <335980.rc1723679288@nixpkgs.nixlore.dev>
In-Reply-To: <335980.patch.c6dccbcd780b@nixpkgs.nixlore.dev>
References: <335980@nixpkgs.nixlore.dev> <335980.patch.c6dccbcd780b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335980#discussion_r1723679288
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-VlGmOdF/XsrZ/9vQ14UuK96LIK8NIkPZk4G4mbS8brg=";
> +  };
> +
> +  cargoHash = "sha256-TAq9FufGsNVsmqCE41REltYRSSLihWJwTMoj0bTxdFc=";
> +
> +  postInstall = ''
> +    # mv $out/bin/lazyjj $out/bin/lazyjj-unwrapped

question: I guess this is left over from a previous iteration?

```suggestion
    # mv $out/bin/lazyjj $out/bin/lazyjj-unwrapped
```
