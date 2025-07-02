From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 02 Jul 2025 10:49:37 +0000
Message-ID: <382756.rc2179742664@nixpkgs.nixlore.dev>
In-Reply-To: <382756.patch.27a07b0ca9c4@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.patch.27a07b0ca9c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2179742664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  pname = "intel-npu-driver";
> +  version = "1.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "linux-npu-driver";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

Vendoring libraries we already have in nixpkgs is not nice.
