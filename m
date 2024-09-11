From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 09:28:57 +0000
Message-ID: <340452.rc1753783721@nixpkgs.nixlore.dev>
In-Reply-To: <340452.rc1753548088@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.rc1753548088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1753783721
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -18,7 +18,7 @@ pkgs
>  
>  ```
>  
> -Where `some-package` is the package name and `so` is the lowercased 2-letter prefix of the package name.
> +Where `some-package` is the variable name of the package and `so` is the lowercased 2-letter prefix of it.

Right...

```suggestion
Where `some-package` is the attribute name corresponding to the package, and `so` is the lowercase 2-letter prefix of the attribute name.
```
