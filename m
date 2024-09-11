From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/README.md: classify and add rules to the naming convention
Date: Wed, 11 Sep 2024 09:05:47 +0000
Message-ID: <340452.rc1753709140@nixpkgs.nixlore.dev>
In-Reply-To: <340452.rc1753548088@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev> <340452.rc1753548088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452#discussion_r1753709140
X-GitHub-Login: Aleksanaa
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

We just told people there are several terms behind "package name", mainly `pname` and "variable name" (or "attribute name" as you suggested), and they can have potential difference in specific situations (like prefixed by a digit).
