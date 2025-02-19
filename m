From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Wed, 19 Feb 2025 07:59:08 +0000
Message-ID: <382756.rc1961153715@nixpkgs.nixlore.dev>
In-Reply-To: <382756.r2625935788@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.r2625935788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1961153715
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-firmware/package.nix b/pkgs/by-name/in/intel-npu-firmware/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +stdenvNoCC.mkDerivation {
> +  pname = "intel-npu-firmware";
> +  version = "1.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "intel";
> +    repo = "linux-npu-driver";
> +    rev = "bd414f6905d587bf4dd49a8f74511b7a5fd6f226";

can you use the tag here instead of rev?
