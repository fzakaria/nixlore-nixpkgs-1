From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Sat, 31 May 2025 03:28:06 +0000
Message-ID: <393261.rc2117151615@nixpkgs.nixlore.dev>
In-Reply-To: <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2117151615
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -64,45 +72,59 @@ buildPythonPackage rec {
>      nanobind
>    ];
>  
> +  dontConfigure = true; # skip cmake configure invocation

```suggestion
  dontUseCmakeConfigure = true;
```
