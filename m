From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icomoon-feather: init at 0-unstable-2024-05-12
Date: Sat, 18 May 2024 06:46:29 +0000
Message-ID: <311170.rc1605687976@nixpkgs.nixlore.dev>
In-Reply-To: <311170.patch.1e2db6c5d8ea@nixpkgs.nixlore.dev>
References: <311170@nixpkgs.nixlore.dev> <311170.patch.1e2db6c5d8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311170#discussion_r1605687976
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icomoon-feather/package.nix b/pkgs/by-name/ic/icomoon-feather/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchgit,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "icomoon-feather";
> +  version = "2024-05-11";

```suggestion
  version = "0-unstable-2024-05-11";
```
