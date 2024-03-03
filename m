From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catamaran: init at 0-unstable-2024-03-02
Date: Sun, 03 Mar 2024 20:16:26 +0000
Message-ID: <292990.rc1510385202@nixpkgs.nixlore.dev>
In-Reply-To: <292990.patch.1cc164265d5a@nixpkgs.nixlore.dev>
References: <292990@nixpkgs.nixlore.dev> <292990.patch.1cc164265d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292990#discussion_r1510385202
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/catamaran/default.nix b/pkgs/data/fonts/catamaran/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  stdenvNoCC,
> +  lib,
> +  fetchzip,
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  pname = "catamaran";
> +  version = "2024-03-02";

```suggestion
  version = "0-unstable-2024-03-02";
```

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
