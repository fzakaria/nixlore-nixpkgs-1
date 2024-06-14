From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Fri, 14 Jun 2024 21:17:34 +0000
Message-ID: <319907.rc1640363601@nixpkgs.nixlore.dev>
In-Reply-To: <319907.patch.0c7d1f60e08a@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.patch.0c7d1f60e08a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1640363601
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gnuplot/default.nix b/pkgs/development/ocaml-modules/gnuplot/default.nix
> @@ -6,7 +6,7 @@ buildDunePackage rec {
>  
>    useDune2 = true;

```suggestion
  duneVersion = "2";
```
This can also likely be 3
