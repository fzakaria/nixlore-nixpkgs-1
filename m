From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Thu, 03 Jul 2025 08:20:51 +0000
Message-ID: <382756.rc2182169556@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc2179737538@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc2179737538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r2182169556
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-firmware/package.nix b/pkgs/by-name/in/intel-npu-firmware/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "linux-npu-driver";
> +    rev = "v${version}";
> +    hash = "sha256-ChiVnZ7SiiW5UIjYmvj9cf1bgS+GPHX279Q9DIA11og=";
> +  };
> +

I removed the entire file and move it to the driver packages' output.
