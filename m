From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: 20.1.1.720 -> 22.1std.2.922
Date: Sat, 30 Dec 2023 19:18:25 +0000
Message-ID: <277610.rc1438690097@nixpkgs.nixlore.dev>
In-Reply-To: <277610.rc1438618682@nixpkgs.nixlore.dev>
References: <277610@nixpkgs.nixlore.dev> <277610.rc1438618682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277610#discussion_r1438690097
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -98,10 +103,10 @@ in buildFHSEnv rec {
>      # https://community.intel.com/t5/Intel-FPGA-Software-Installation/Running-Quartus-Prime-Standard-on-WSL-crashes-in-libudev-so/m-p/1189032
>      #
>      # But, as can be seen in the above resource, LD_PRELOADing libudev breaks
> -    # compiling encrypted device libraries in ModelSim (with error
> +    # compiling encrypted device libraries in Questa (with error
>      # `(vlog-2163) Macro `<protected> is undefined.`), so only use LD_PRELOAD
>      # for non-ModelSim wrappers.

If you fix that s/ModelSim/Questa above I'll approve.
