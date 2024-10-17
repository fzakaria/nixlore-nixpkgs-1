From: "fndov" <fndov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 01:45:23 +0000
Message-ID: <349169.rc1803996670@nixpkgs.nixlore.dev>
In-Reply-To: <349169.rc1803939150@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev> <349169.rc1803939150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169#discussion_r1803996670
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    fi
> +
> +    $out/bin/nixedit --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fndov/nixedit";
> +    description = "A NixOS Multipurpose CLI/TUI Utility";

* `meta.description` must:
  * Be short, just one sentence. ✅
  * Be capitalized. ✅
  * Not start with the definite or an indefinite article. ✅
  * Not start with the package name. ✅
    * More generally, it should not refer to the package name. ✅
  * Not end with a period (or any punctuation for that matter). ✅
  * Provide factual information. ✅
    * Avoid subjective language. ✅
    
I need more information if there's a problem.
