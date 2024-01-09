From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Tue, 09 Jan 2024 01:21:13 +0000
Message-ID: <278498.rc1445531475@nixpkgs.nixlore.dev>
In-Reply-To: <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.patch.c1a4483d012d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1445531475
X-GitHub-Login: eclairevoyant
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

please add comments to all patches explaining their purpose
