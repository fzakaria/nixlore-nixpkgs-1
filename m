From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Mon, 13 Oct 2025 13:11:58 +0000
Message-ID: <406555.rc2426315176@nixpkgs.nixlore.dev>
In-Reply-To: <406555.rc2426201622@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev> <406555.rc2426201622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#discussion_r2426315176
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlnat/default.nix b/pkgs/development/ocaml-modules/ocamlnat/default.nix
> @@ -7,9 +7,6 @@
>    ounit,
>  }:
>  
> -# https://github.com/bmeurer/ocamlnat/issues/3
> -assert lib.versionOlder ocaml.version "4";

From looking at `ocaml-ng` the oldest I'm seeing is `4.0.1` so yes this can probably just be dropped. But that's seems out of scope for this PR.
