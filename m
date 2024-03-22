From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensta: Add new package
Date: Fri, 22 Mar 2024 22:03:13 +0000
Message-ID: <298013.rc1536266402@nixpkgs.nixlore.dev>
In-Reply-To: <298013@nixpkgs.nixlore.dev>
References: <298013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298013#discussion_r1536266402
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/opensta/default.nix b/pkgs/applications/science/electronics/opensta/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "-DUSE_CUDD=ON"
> +    "-DCUDD_DIR=${cudd}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "OpenSTA - Parallax Static Timing Analyzer";
> +    homepage = "https://github.com/parallaxsw/OpenSTA";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
