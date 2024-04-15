From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jrl-cmakemodules: init at 0-unstable-2024-04-12
Date: Mon, 15 Apr 2024 00:41:52 +0000
Message-ID: <303339.rc1565014044@nixpkgs.nixlore.dev>
In-Reply-To: <303339.patch.48e5f7743f9b@nixpkgs.nixlore.dev>
References: <303339@nixpkgs.nixlore.dev> <303339.patch.48e5f7743f9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303339#discussion_r1565014044
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jr/jrl-cmakemodules/package.nix b/pkgs/by-name/jr/jrl-cmakemodules/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "jrl-cmakemodules";
> +  version = "unstable-2024-04-12";

```suggestion
  version = "0-unstable-2024-04-12";
```

https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming
