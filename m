From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] intel-npu-driver: init at 1.26.0
Date: Tue, 04 Mar 2025 02:12:01 +0000
Message-ID: <382756.rc1978496641@nixpkgs.nixlore.dev>
In-Reply-To: <382756.rc1978323305@nixpkgs.nixlore.dev>
References: <382756@nixpkgs.nixlore.dev> <382756.rc1978323305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382756#discussion_r1978496641
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-npu-driver/package.nix b/pkgs/by-name/in/intel-npu-driver/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    mainProgram = "npu-umd-test";
> +    maintainers = with lib.maintainers; [ pseudocc ];
> +  };
> +
> +  passthru = {
> +    inherit standalone;
> +
> +    level-zero = stdenv.mkDerivation {

somehow missed it, will remove this whole part.
