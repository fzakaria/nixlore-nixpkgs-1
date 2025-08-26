From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cohttp: 5.3.1 -> 6.2.0 and init cohttp-eio
Date: Tue, 26 Aug 2025 07:58:08 +0000
Message-ID: <411517.rc2300146231@nixpkgs.nixlore.dev>
In-Reply-To: <411517.patch.ec1e7ec67ff8@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev> <411517.patch.ec1e7ec67ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517#discussion_r2300146231
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/eio.nix b/pkgs/development/ocaml-modules/cohttp/eio.nix
> @@ -0,0 +1,36 @@
> [...]
> +  inherit (cohttp)
> +    version
> +    src
> +    ;
> +
> +  minimalOCamlVersion = "5.1";
> +
> +  duneVersion = "3";

```suggestion
```
The default is `duneVersion = "3";` so this is not needed
