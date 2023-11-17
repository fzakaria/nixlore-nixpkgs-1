From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachimarupop: init at 2022.07.12
Date: Fri, 17 Nov 2023 00:28:52 +0000
Message-ID: <267767.rc1396532486@nixpkgs.nixlore.dev>
In-Reply-To: <267767.patch.a3c3057180b3@nixpkgs.nixlore.dev>
References: <267767@nixpkgs.nixlore.dev> <267767.patch.a3c3057180b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267767#discussion_r1396532486
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hachimarupop/package.nix b/pkgs/by-name/ha/hachimarupop/package.nix
> @@ -0,0 +1,29 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "hachimarupop";
> +  version = "2022.07.12";

```suggestion
  version = "unstable-2022-07-12";
```
