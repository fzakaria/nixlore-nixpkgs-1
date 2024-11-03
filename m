From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: clean + python3Packages.doxmlparser: init at 1.12.0
Date: Sun, 03 Nov 2024 19:50:18 +0000
Message-ID: <334150.rc1827054019@nixpkgs.nixlore.dev>
In-Reply-To: <334150.patch.8955bab27aff@nixpkgs.nixlore.dev>
References: <334150@nixpkgs.nixlore.dev> <334150.patch.8955bab27aff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334150#discussion_r1827054019
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/doxmlparser.nix b/pkgs/development/tools/documentation/doxygen/doxmlparser.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    inherit (doxygen.meta)
> +      license
> +      homepage
> +      changelog
> +      platforms
> +      ;
> +    description = "easier to parse the XML output produced by doxygen";

```suggestion
    description = "Library to parse the XML output produced by doxygen";
```
