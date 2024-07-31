From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nstool: init at 1.9.0
Date: Wed, 31 Jul 2024 12:42:32 +0000
Message-ID: <330710.rc1698444729@nixpkgs.nixlore.dev>
In-Reply-To: <330710.patch.3f900de54047@nixpkgs.nixlore.dev>
References: <330710@nixpkgs.nixlore.dev> <330710.patch.3f900de54047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330710#discussion_r1698444729
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ns/nstool/package.nix b/pkgs/by-name/ns/nstool/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "nstool";
> +  version = "1.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jakcron";
> +    repo = pname;

https://github.com/NixOS/nixpkgs/issues/277994
```suggestion
    repo = "nstool";
```
