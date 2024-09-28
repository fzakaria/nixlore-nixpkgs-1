From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: 2.0.0-beta.40 -> 2.0.0-beta.43
Date: Sat, 28 Sep 2024 11:02:25 +0000
Message-ID: <341333.rc1779464803@nixpkgs.nixlore.dev>
In-Reply-To: <341333.patch.58a08b59ae07@nixpkgs.nixlore.dev>
References: <341333@nixpkgs.nixlore.dev> <341333.patch.58a08b59ae07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341333#discussion_r1779464803
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -2,29 +2,39 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "yutto-dev";
> -    repo = "biliass";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-hBorYAqtxTZ4LElxxJOGxC2g7sBRhRKVv6HOVHZn9FA=";
> +    repo = "yutto";
> +    rev = "biliass@${version}";

```suggestion
    rev = "refs/tags/biliass@${version}";
```
