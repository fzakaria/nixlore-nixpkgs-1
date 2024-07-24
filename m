From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.janestreet: 0.16 -> 0.17
Date: Wed, 24 Jul 2024 15:28:18 +0000
Message-ID: <329201.rc1690021826@nixpkgs.nixlore.dev>
In-Reply-To: <329201.patch.f9e64424fcde@nixpkgs.nixlore.dev>
References: <329201@nixpkgs.nixlore.dev> <329201.patch.f9e64424fcde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329201#discussion_r1690021826
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix b/pkgs/development/ocaml-modules/janestreet/janePackage_0_17.nix
> @@ -0,0 +1,31 @@
> [...]
> +, minimalOCamlVersion ? "5.1"
> +, doCheck ? true
> +, buildInputs ? [ ]
> +, ...
> +}@args:
> +
> +buildDunePackage (args // {
> +  duneVersion = "3";

```suggestion
```

This is not needed.
