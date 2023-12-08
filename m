From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: 1.10.3 -> 1.10.7
Date: Fri, 08 Dec 2023 14:50:38 +0000
Message-ID: <272763.rc1420595099@nixpkgs.nixlore.dev>
In-Reply-To: <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
References: <272763@nixpkgs.nixlore.dev> <272763.patch.780e8ab5a873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272763#discussion_r1420595099
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -13,13 +14,13 @@
> [...]
>      owner = "Dummerle";
>      repo = "Rare";
>      rev = "refs/tags/${version}";
> -    hash = "sha256-7KER9gCpqjEKikQTVHsvwX6efCb9L0ut6OBjjLBW2tI=";
> +    hash = "sha256-LtnWjrXlb1Ew+e+5EMymB1KB9WFP/uLnwb0OZb4xmrw=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  nativeBuildInputs = [
    setuptools
```

Related to the `pyproject = true;` comment. It will pick the `setup.py` file to build it. Remember to add it to the parameters above.
