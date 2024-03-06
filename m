From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu-rs: 5.5.2 -> 5.5.3
Date: Wed, 06 Mar 2024 02:56:48 +0000
Message-ID: <268547.rc1513751023@nixpkgs.nixlore.dev>
In-Reply-To: <268547.patch.3fae0e206d53@nixpkgs.nixlore.dev>
References: <268547@nixpkgs.nixlore.dev> <268547.patch.3fae0e206d53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268547#discussion_r1513751023
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -19,13 +19,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "dmenu-rs";
> -  version = "5.5.2";
> +  version = "5.5.3";
>  
>    src = fetchFromGitHub {
>      owner = "Shizcow";
>      repo = pname;

```suggestion
    repo = "dmenu-rs";
```
#277994
