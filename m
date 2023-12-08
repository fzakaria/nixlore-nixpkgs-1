From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.3 -> 1.10.7
Date: Fri, 08 Dec 2023 14:51:14 +0000
Message-ID: <272763.rc1420595965@nixpkgs.nixlore.dev>
In-Reply-To: <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
References: <272763@nixpkgs.nixlore.dev> <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272763#discussion_r1420595965
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -13,13 +14,13 @@
>  
>  buildPythonApplication rec {
>    pname = "rare";
> -  version = "1.10.3";
> +  version = "1.10.6";
>  
>    src = fetchFromGitHub {
>      owner = "Dummerle";

```suggestion
    owner = "RareDevs";
```
Based on the change of the `meta.homepage`
