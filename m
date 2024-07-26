From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Fri, 26 Jul 2024 13:29:07 +0000
Message-ID: <328258.c2252769392@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2252769392
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328258 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "7.0" "8.0" "8.6" ]; cudaEnableForwardCompat = false; allowUnfreePredicate = p: builtins.all ( license: license.free || builtins.elem license.shortName [ "CUDA EULA" "cuDNN EULA" "cuTENSOR EULA" "NVidia OptiX EULA" ] ) (if builtins.isList p.meta.license then p.meta.license else [ p.meta.license ]); permittedInsecurePackages = [ "electron-24.8.6" "zotero-6.0.27" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python312Packages.vllm
- python312Packages.vllm.dist

  14 packages built:

- python311Packages.lm-format-enforcer
- python311Packages.lm-format-enforcer.dist
- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.pyairports
- python311Packages.pyairports.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.lm-format-enforcer
- python312Packages.lm-format-enforcer.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.pyairports
- python312Packages.pyairports.dist
