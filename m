From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Tue, 26 Aug 2025 07:57:37 +0000
Message-ID: <411517.rc2300144637@nixpkgs.nixlore.dev>
In-Reply-To: <411517.patch.eec3d569de67@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev> <411517.patch.eec3d569de67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#discussion_r2300144637
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/http.nix b/pkgs/development/ocaml-modules/cohttp/http.nix
> @@ -0,0 +1,18 @@
> [...]
> +buildDunePackage {
> +  pname = "http";
> +  inherit (cohttp)
> +    version
> +    src
> +    ;
> +
> +  duneVersion = "3";

```suggestion
```
