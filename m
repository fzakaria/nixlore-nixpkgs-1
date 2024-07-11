From: "zazedd" <zazedd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.get-activity: init at 2.0.1
Date: Thu, 11 Jul 2024 14:11:53 +0000
Message-ID: <326265.rc1674088812@nixpkgs.nixlore.dev>
In-Reply-To: <326265.rc1674077477@nixpkgs.nixlore.dev>
References: <326265@nixpkgs.nixlore.dev> <326265.rc1674077477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326265#discussion_r1674088812
X-GitHub-Login: zazedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/get-activity/lib.nix b/pkgs/development/ocaml-modules/get-activity/lib.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [ ppx_expect alcotest ];
> +
> +  propagatedBuildInputs = [
> +    astring
> +    curly
> +    fmt
> +    logs
> +    ppx_yojson_conv

How did you figure this out?
