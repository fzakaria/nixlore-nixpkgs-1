From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Tue, 09 Jan 2024 12:21:24 +0000
Message-ID: <278498.rc1446025313@nixpkgs.nixlore.dev>
In-Reply-To: <278498.rc1445531475@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.rc1445531475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1446025313
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      comment = "A lightweight user-friendly Java/Android Bytecode Viewer, Decompiler & More.";
> +      categories = [ "Security" ];
> +      startupNotify = false;
> +    })
> +  ];
> +
> +  patches = [
> +    ./make-deterministic.patch

Smth like
```suggestion
    # Make vendoring deterministic by pinning Maven plugin dependencies
    ./make-deterministic.patch
```
?
