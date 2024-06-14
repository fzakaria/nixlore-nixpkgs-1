From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] build-support/ocaml: deprecate minimumOCamlVersion
Date: Fri, 14 Jun 2024 21:17:45 +0000
Message-ID: <319907.rc1640363727@nixpkgs.nixlore.dev>
In-Reply-To: <319907.patch.91f66a8a0732@nixpkgs.nixlore.dev>
References: <319907@nixpkgs.nixlore.dev> <319907.patch.91f66a8a0732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319907#discussion_r1640363727
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lacaml/default.nix b/pkgs/development/ocaml-modules/lacaml/default.nix
> @@ -10,7 +10,7 @@ buildDunePackage rec {
>  
>    useDune2 = true;

```suggestion
  duneVersion = "2";
```
This can also likely be 3
