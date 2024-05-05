From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Radicle-cli: 0.6.1 -> 1.0.0-rc8
Date: Sun, 05 May 2024 14:08:13 +0000
Message-ID: <301511.rc1590322794@nixpkgs.nixlore.dev>
In-Reply-To: <301511.patch.ab327ff3a122@nixpkgs.nixlore.dev>
References: <301511@nixpkgs.nixlore.dev> <301511.patch.ab327ff3a122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301511#discussion_r1590322794
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -18,28 +18,15 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "radicle-cli";
> -  version = "0.6.1";
> +  version = "1.0.0-rc8";

```suggestion
  version = "1.0.0-rc.8";
```

For consistency with upstream.
