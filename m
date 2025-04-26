From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2024.1_5118 -> 2024.4_5253
Date: Sat, 26 Apr 2025 21:26:37 +0000
Message-ID: <397100.rc2061625189@nixpkgs.nixlore.dev>
In-Reply-To: <397100.patch.e02b0507c55d@nixpkgs.nixlore.dev>
References: <397100@nixpkgs.nixlore.dev> <397100.patch.e02b0507c55d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397100#discussion_r2061625189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -15,11 +15,11 @@ let
> [...]
>    pname = "moneydance";
> -  version = "2024.1_5118";
> +  version = "2024.4_5253";
>  
>    src = fetchzip {
> -    url = "https://infinitekind.com/stabledl/2024_5118/moneydance-linux.tar.gz";
> -    hash = "sha256-wwSb3CuhuXB4I9jq+TpLPbd1k9UzqQbAaZkGKgi+nns=";
> +    url = "https://infinitekind.com/stabledl/2024.4.5253/moneydance-linux.tar.gz";

```suggestion
    url = "https://infinitekind.com/stabledl/${lib.replaceStrings ["_"] ["."] version}/moneydance-linux.tar.gz";
```
