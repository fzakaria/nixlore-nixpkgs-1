From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sby: 2021.11.30 -> 0.44, run tests, rename from symbiyosys
Date: Sun, 18 Aug 2024 16:33:47 +0000
Message-ID: <335464.rc1721014011@nixpkgs.nixlore.dev>
In-Reply-To: <335464.patch.d8c6613d55b2@nixpkgs.nixlore.dev>
References: <335464@nixpkgs.nixlore.dev> <335464.patch.d8c6613d55b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335464#discussion_r1721014011
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sby/package.nix b/pkgs/by-name/sb/sby/package.nix
> @@ -1,20 +1,27 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "YosysHQ";
> -    repo  = "SymbiYosys";
> -    rev   = "b409b1179e36d2a3fff66c85b7d4e271769a2d9e";
> -    hash  = "sha256-S7of2upntiMkSdh4kf1RsrjriS31Eh8iEcVvG36isQg=";
> +    repo  = "sby";
> +    rev   = "yosys-0.44";

```suggestion
    rev   = "yosys-${version}";
```
