From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Tue, 05 Dec 2023 05:08:11 +0000
Message-ID: <272139.rc1414886261@nixpkgs.nixlore.dev>
In-Reply-To: <272139.patch.84bb50caec7b@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev> <272139.patch.84bb50caec7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#discussion_r1414886261
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -10,24 +10,24 @@ with lib;
> [...]
>  
>    throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
>  
>    srcs = {
>      x86_64-linux = fetchzip {
>        url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
> -      sha256 = "sha256-UfzHkgqxEaSsoiDwFLsyIBW2min9AvSBrLPJ2MlKh3U=";
> +      sha256 = "sha256-JVeJY0VUNyIeR/IQcfoLBN0I1WQNFy7PpCjzk5bPv/Q=";

```suggestion
      hash = "sha256-JVeJY0VUNyIeR/IQcfoLBN0I1WQNFy7PpCjzk5bPv/Q=";
```
