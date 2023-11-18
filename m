From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astyle: 3.1 -> 3.4.10
Date: Sat, 18 Nov 2023 11:05:26 +0000
Message-ID: <266927.rc1398188934@nixpkgs.nixlore.dev>
In-Reply-To: <266927.patch.fc1e1f36dc1b@nixpkgs.nixlore.dev>
References: <266927@nixpkgs.nixlore.dev> <266927.patch.fc1e1f36dc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266927#discussion_r1398188934
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/astyle/default.nix b/pkgs/development/tools/misc/astyle/default.nix
> @@ -2,25 +2,20 @@
> [...]
> -
>    nativeBuildInputs = [ cmake ];
>  
>    meta = with lib; {
>      description = "Source code indenter, formatter, and beautifier for C, C++, C# and Java";
>      homepage = "https://astyle.sourceforge.net/";
>      license = licenses.lgpl3;
> +    maintainers = with stdenv.lib.maintainers; [ carlossless ];

```suggestion
    maintainers = with maintainers; [ carlossless ];
```

Editor autocomplete typo maybe?

CI fails here
