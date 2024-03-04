From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 2.0.1 -> 2.0.3
Date: Mon, 04 Mar 2024 23:01:57 +0000
Message-ID: <291469.rc1511906733@nixpkgs.nixlore.dev>
In-Reply-To: <291469.patch.528c73015f19@nixpkgs.nixlore.dev>
References: <291469@nixpkgs.nixlore.dev> <291469.patch.528c73015f19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291469#discussion_r1511906733
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -143,6 +143,7 @@ stdenv.mkDerivation rec {
>        "Scalable, Portable and Distributed Gradient Boosting (GBDT, GBRT or GBM) Library";
>      homepage = "https://github.com/dmlc/xgboost";
>      license = licenses.asl20;
> +    meta.mainProgram = "xgboost";

```suggestion
    mainProgram = "xgboost";
```
