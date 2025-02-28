From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-i2c: init at 0-unstable-2024-12-16
Date: Fri, 28 Feb 2025 21:53:33 +0000
Message-ID: <371679.rc1976049075@nixpkgs.nixlore.dev>
In-Reply-To: <371679.patch.98d4d387a725@nixpkgs.nixlore.dev>
References: <371679@nixpkgs.nixlore.dev> <371679.patch.98d4d387a725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371679#discussion_r1976049075
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-i2c/default.nix b/pkgs/os-specific/linux/amdgpu-i2c/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "amdgpu-i2c";
> +  version = "0.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "twifty";
> +    repo = pname;
> +    rev = "master";

You'll need to put down a specific revision (commit) here - `master` is a moving target, and the hash below will soon be out of date.
