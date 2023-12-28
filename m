From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Thu, 28 Dec 2023 17:18:48 +0000
Message-ID: <277049.rc1437793591@nixpkgs.nixlore.dev>
In-Reply-To: <277049.patch.52044259acb0@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev> <277049.patch.52044259acb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#discussion_r1437793591
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/swig/4.nix b/pkgs/development/tools/misc/swig/4.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "SWIG, an interface compiler that connects C/C++ code to higher-level languages";

```suggestion
    description = "Interface compiler that connects C/C++ code to higher-level languages";
```
