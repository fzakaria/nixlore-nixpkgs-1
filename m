From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Fri, 14 Jun 2024 21:15:57 +0000
Message-ID: <319907.rc1640362075@nixpkgs.nixlore.dev>
In-Reply-To: <319907.patch.17c95ded68f5@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.patch.17c95ded68f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1640362075
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/earley/default.nix b/pkgs/development/ocaml-modules/earley/default.nix
> @@ -12,7 +12,7 @@ buildDunePackage rec {
>      sha256 = "1vi58zdxchpw6ai0bz9h2ggcmg8kv57yk6qbx82lh47s5wb3mz5y";
>    };
>  
> -  minimumOCamlVersion = "4.07";
> +  minimalOCamlVersion = "4.07";
>    useDune2 = true;

```suggestion
  duneVersion = "2";
```
Unless it can even be 3.
