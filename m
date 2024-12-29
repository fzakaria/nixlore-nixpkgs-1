From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] flet-client-flutter: 0.24.1 -> 0.25.2
Date: Sun, 29 Dec 2024 20:32:24 +0000
Message-ID: <368599.rc1899189316@nixpkgs.nixlore.dev>
In-Reply-To: <368599.patch.ef7ee8f3b354@nixpkgs.nixlore.dev>
References: <368599@nixpkgs.nixlore.dev> <368599.patch.ef7ee8f3b354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368599#discussion_r1899189316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
> @@ -14,17 +14,18 @@
> [...]
>    pname = "flet-client-flutter";
> -  version = "0.24.1";
> +  version = "0.25.2";
>  
>    src = fetchFromGitHub {
>      owner = "flet-dev";
>      repo = "flet";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
