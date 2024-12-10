From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Tue, 10 Dec 2024 13:58:19 +0000
Message-ID: <361077.rc1878146520@nixpkgs.nixlore.dev>
In-Reply-To: <361077.patch.d748cb403ea2@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev> <361077.patch.d748cb403ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#discussion_r1878146520
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
> @@ -6,12 +6,12 @@
> [...]
> -  version = "4.0.5455";
> +  version = "4.0.6594";
>    src = fetchFromGitHub {
>      owner = "Azure";
>      repo = "azure-functions-core-tools";
>      rev = version;
> -    sha256 = "sha256-Ip1m0/l0YWFosYfp8UeREg9DP5pnvRnXyAaAuch7Op4=";
> +    sha256 = "sha256-tUNiyvIjaIrdo6377IdXND7YgIk9zKkazDHV4kiWYa8=";

```suggestion
    hash = "sha256-tUNiyvIjaIrdo6377IdXND7YgIk9zKkazDHV4kiWYa8=";
```
