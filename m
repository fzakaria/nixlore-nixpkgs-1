From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.bigstringaf: 0.9.0 -> 0.10.0
Date: Tue, 18 Feb 2025 03:58:42 +0000
Message-ID: <373638.rc1959025413@nixpkgs.nixlore.dev>
In-Reply-To: <373638.patch.12732826b270@nixpkgs.nixlore.dev>
References: <373638@nixpkgs.nixlore.dev> <373638.patch.12732826b270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373638#discussion_r1959025413
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bigstringaf/default.nix b/pkgs/development/ocaml-modules/bigstringaf/default.nix
> @@ -4,28 +4,44 @@
> [...]
>  
>  buildDunePackage rec {
>    pname = "bigstringaf";
> -  version = "0.9.0";
> +  version = "0.10.0";
>  
>    minimalOCamlVersion = "4.08";
>    duneVersion = "3";

```suggestion
```

This redundant line can be removed.
