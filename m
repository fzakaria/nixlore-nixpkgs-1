From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pypng,python312Packages.pypng: fix test scripts
Date: Sat, 18 May 2024 12:46:47 +0000
Message-ID: <312485.rc1605785309@nixpkgs.nixlore.dev>
In-Reply-To: <312485.rc1605784919@nixpkgs.nixlore.dev>
References: <312485@nixpkgs.nixlore.dev> <312485.rc1605784919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312485#discussion_r1605785309
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
> @@ -21,7 +22,35 @@ buildPythonPackage rec {
> [...]
> +      substituteInPlace $file --replace-quiet "pripamtopng" "$out/bin/pripamtopng"
> +      substituteInPlace $file --replace-quiet "priplan9topng" "$out/bin/priplan9topng"
> +      substituteInPlace $file --replace-quiet "pripnglsch" "$out/bin/pripnglsch"
> +      substituteInPlace $file --replace-quiet "pripngtopam" "$out/bin/pripngtopam"
> +      substituteInPlace $file --replace-quiet "prirowpng" "$out/bin/prirowpng"
> +      substituteInPlace $file --replace-quiet "priweavepng" "$out/bin/priweavepng"
> +    done
> +  '';

Yeah, fair enough - I did think of that first, wasn't sure if messing with the path was a idiomatic way - updating
