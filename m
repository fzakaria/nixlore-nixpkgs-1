From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-proxy-virtwl: unstable-2023-08-13 -> unstable-2023-10-27
Date: Tue, 31 Oct 2023 05:35:37 +0000
Message-ID: <264161.rc1377075464@nixpkgs.nixlore.dev>
In-Reply-To: <264161.patch.cd6a20df054d@nixpkgs.nixlore.dev>
References: <264161@nixpkgs.nixlore.dev> <264161.patch.cd6a20df054d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264161#discussion_r1377075464
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/wayland/default.nix b/pkgs/development/ocaml-modules/wayland/default.nix
> @@ -2,28 +2,29 @@
> [...]
>  buildDunePackage rec {
>    pname = "wayland";
> -  version = "1.1";
> +  version = "2.0";
>  
> -  minimalOCamlVersion = "4.08";
> +  minimalOCamlVersion = "5.0";
>    duneVersion = "3";

```suggestion
```

This line can be dropped.
