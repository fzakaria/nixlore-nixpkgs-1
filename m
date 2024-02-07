From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding HTcondor 23.3.0 and scitoken-cpp 1.1.0
Date: Wed, 07 Feb 2024 20:26:30 +0000
Message-ID: <287034.rc1482048189@nixpkgs.nixlore.dev>
In-Reply-To: <287034.patch.3ddc412dcff5@nixpkgs.nixlore.dev>
References: <287034@nixpkgs.nixlore.dev> <287034.patch.3ddc412dcff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287034#discussion_r1482048189
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scitoken-cpp/package.nix b/pkgs/by-name/sc/scitoken-cpp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sqlite
> +  ];
> +
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/scitokens/scitokens-cpp/";
> +    description =
> +      "A C++ implementation of the SciTokens library with a C library interface.";

```suggestion
      "A C++ implementation of the SciTokens library with a C library interface";
```
ditto
