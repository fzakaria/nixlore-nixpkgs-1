From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: 0.17.1-Beta -> 0.18.2-Beta
Date: Tue, 15 Apr 2025 02:07:10 +0000
Message-ID: <398427.rc2043352995@nixpkgs.nixlore.dev>
In-Reply-To: <398427.patch.291e8e4ac50b@nixpkgs.nixlore.dev>
References: <398427@nixpkgs.nixlore.dev> <398427.patch.291e8e4ac50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398427#discussion_r2043352995
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation {
>  
>    src = fetchzip {
>      url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
> -    sha256 = "sha256-IMU0s57dpes7Vm2Wv191LwkRgiF+ZIqNWHzrl4a1Pm0=";
> +    sha256 = "sha256-46vSv/Hj36zF/WfZIBGBjGfC2683zFlYdlO9fc8BeHc=";

update hash to `0.18.2-Beta` version
```suggestion
    sha256 = "sha256-/Fc4Zk8KvAdaKXyHmeL9nh79CAQLx/Y6URFWIOL5YyQ=";
```
