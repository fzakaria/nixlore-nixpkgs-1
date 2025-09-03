From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 03 Sep 2025 15:10:21 +0000
Message-ID: <382756.rc2319294639@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc2319115293@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc2319115293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2319294639
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "intel-npu-driver";
> +  version = "1.23.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "linux-npu-driver";
> +    rev = "v${version}";

applied.
