From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsad: init at 22.10.0
Date: Sat, 20 Jul 2024 22:05:01 +0000
Message-ID: <319034.rc1685542765@nixpkgs.nixlore.dev>
In-Reply-To: <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
References: <319034@nixpkgs.nixlore.dev> <319034.patch.c2988fb3ad01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319034#discussion_r1685542765
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gsad/package.nix b/pkgs/by-name/gs/gsad/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    libtasn1
> +  ];
> +
> +  unpackPhase = ''
> +    mkdir -p $out/share/gvm/gsad/web
> +    mkdir -p $out/gsad
> +    cp -R $src1/* $out/share/gvm/gsad/web
> +    cp -R $src2/* $out/gsad

```suggestion
    cp -R $src2/* $out/gsad
```

Why this makes sense? Two sources? Two versions? You need to explain this. Add comments.
