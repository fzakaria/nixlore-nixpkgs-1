From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Fri, 14 Jun 2024 21:18:04 +0000
Message-ID: <319907.rc1640363895@nixpkgs.nixlore.dev>
In-Reply-To: <319907.r2119309342@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.r2119309342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1640363895
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix b/pkgs/development/ocaml-modules/ocaml-syntax-shims/default.nix
> @@ -11,6 +9,8 @@ buildDunePackage rec {
>      sha256 = "1j7848khli4p7j8i2kmnvhdnhcwhy3zgdpf5ds5ic30ax69y3cl9";
>    };
>  
> +  minimalOCamlVersion = "4.02.3";
> +
>    useDune2 = true;

```suggestion
  duneVersion = "2";
```
This can also likely be 3
