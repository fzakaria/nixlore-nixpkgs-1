From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espresso: init at 2.4
Date: Thu, 04 Jan 2024 01:46:12 +0000
Message-ID: <272597.rc1441184423@nixpkgs.nixlore.dev>
In-Reply-To: <272597.patch.7ebba977b0bb@nixpkgs.nixlore.dev>
References: <272597@nixpkgs.nixlore.dev> <272597.patch.7ebba977b0bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272597#discussion_r1441184423
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/espresso/package.nix b/pkgs/by-name/es/espresso/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-z5By57VbmIt4sgRgvECnLbZklnDDWUA6fyvWVyXUzsI=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +
> +  enableParallelBuilding = true;

```suggestion
```
`cmake` already sets this by default.
