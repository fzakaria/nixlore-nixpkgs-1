From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papilo: init at 2.3.0
Date: Fri, 23 Aug 2024 22:28:12 +0000
Message-ID: <273295.rc1729571685@nixpkgs.nixlore.dev>
In-Reply-To: <273295.patch.06ce1d333091@nixpkgs.nixlore.dev>
References: <273295@nixpkgs.nixlore.dev> <273295.patch.06ce1d333091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273295#discussion_r1729571685
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  strictDeps = true;
> +
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://scipopt.org/";
> +    description = "Parallel Presolve for Integer and Linear Optimization";
> +    license = with lib.licenses; [ lgpl3 ];

```suggestion
    license = with lib.licenses; [ lgpl3Plus ];
```
