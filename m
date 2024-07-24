From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Wed, 24 Jul 2024 14:47:27 +0000
Message-ID: <328258.c2248210167@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2248210167
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328258 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "7.0" "8.0" "8.6" ]; cudaEnableForwardCompat = false; allowUnfreePredicate = p: builtins.all ( license: license.free || builtins.elem license.shortName [ "CUDA EULA" "cuDNN EULA" "cuTENSOR EULA" "NVidia OptiX EULA" ] ) (if builtins.isList p.meta.license then p.meta.license else [ p.meta.license ]); permittedInsecurePackages = [ "electron-24.8.6" "zotero-6.0.27" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python311Packages.outlines
- python311Packages.outlines.dist
- python311Packages.vllm
- python311Packages.vllm.dist
- python312Packages.outlines
- python312Packages.outlines.dist
- python312Packages.vllm
- python312Packages.vllm.dist

  12 packages built:

- python311Packages.lm-format-enforcer
- python311Packages.lm-format-enforcer.dist
- python311Packages.prometheus-fastapi-instrumentator
- python311Packages.prometheus-fastapi-instrumentator.dist
- python311Packages.pyairports
- python311Packages.pyairports.dist
- python312Packages.lm-format-enforcer
- python312Packages.lm-format-enforcer.dist
- python312Packages.prometheus-fastapi-instrumentator
- python312Packages.prometheus-fastapi-instrumentator.dist
- python312Packages.pyairports
- python312Packages.pyairports.dist
