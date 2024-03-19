From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/strings: Add makeIncludePath
Date: Tue, 19 Mar 2024 20:44:37 +0000
Message-ID: <296237.rc1531087242@nixpkgs.nixlore.dev>
In-Reply-To: <296237.patch.bed284206e03@nixpkgs.nixlore.dev>
References: <296237@nixpkgs.nixlore.dev> <296237.patch.bed284206e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296237#discussion_r1531087242
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -206,6 +206,18 @@ rec {
>    */
>    makeLibraryPath = makeSearchPathOutput "lib" "lib";
>  
> +  /* Construct a include search path (such as C_INCLUDE_PATH) containing the
> +     includes for a set of packages

```suggestion
     header files for a set of packages or paths.
```

clarify wording slightly
