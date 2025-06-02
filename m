From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fittrackee: 0.9.10 -> 0.10.2
Date: Mon, 02 Jun 2025 18:33:25 +0000
Message-ID: <413109.rc2121890986@nixpkgs.nixlore.dev>
In-Reply-To: <413109.patch.dadbfdb3434d@nixpkgs.nixlore.dev>
References: <413109@nixpkgs.nixlore.dev> <413109.patch.dadbfdb3434d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413109#discussion_r2121890986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticmap3/default.nix b/pkgs/development/python-modules/staticmap3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # Tests seem to be broken
> +  # doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Small, python-based library for creating map images with lines and markers";
> +    homepage = "https://pypi.org/project/staticmap/";
> +    license = with licenses; [ asl20 ];

```suggestion
    license = lib.licenses.asl20;
```
