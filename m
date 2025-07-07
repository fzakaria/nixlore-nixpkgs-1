From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml: 6.0.1 -> 6.1.0
Date: Mon, 07 Jul 2025 08:35:41 +0000
Message-ID: <423008.rc2189369358@nixpkgs.nixlore.dev>
In-Reply-To: <423008.rc2189218695@nixpkgs.nixlore.dev>
References: <423008@nixpkgs.nixlore.dev> <423008.rc2189218695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423008#discussion_r2189369358
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler.nix
> @@ -10,7 +10,7 @@
>    menhir,
>    menhirLib,
>    sedlex,
> -  version ? if lib.versionAtLeast ocaml.version "4.11" then "6.0.1" else "5.8.2",
> +  version ? if lib.versionAtLeast ocaml.version "4.13" then "6.1.0" else "5.9.1",

Sorry my bad I was trying to build a couple packages depends on jsoo with 5.9.1 but I realized I wasn't using ocaml 4.08

I tried 4.08 and the failures are caused by `reason-3.15.0 is not available for OCaml 4.08.1`
