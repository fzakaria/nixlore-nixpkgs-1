From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmoji: init at 0.5.1
Date: Sat, 10 Aug 2024 14:41:58 +0000
Message-ID: <333697.rc1712657432@nixpkgs.nixlore.dev>
In-Reply-To: <333697.patch.a5e85e2ff5ee@nixpkgs.nixlore.dev>
References: <333697@nixpkgs.nixlore.dev> <333697.patch.a5e85e2ff5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333697#discussion_r1712657432
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmoji/package.nix b/pkgs/by-name/xm/xmoji/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ]);
> +
> +  makeFlagsArray = [ "prefix=${placeholder "out"}" ];
> +
> +  meta = {
> +    description = "Plain X11 emoji keyboard";
> +    homepage = "https://github.com/Zirias/xmoji";
> +    lib = lib.licenses.bsd2;

_You meant to say_

```suggestion
    license = lib.licenses.bsd2;
```

? --  Google (TM) Search
