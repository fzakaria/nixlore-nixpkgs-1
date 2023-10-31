From: "Cyberavater" <Cyberavater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel compute-runtime (Intel GPU driver)
Date: Tue, 31 Oct 2023 07:02:24 +0000
Message-ID: <264522.c1786562844@nixpkgs.nixlore.dev>
In-Reply-To: <264522@nixpkgs.nixlore.dev>
References: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522#issuecomment-1786562844
X-GitHub-Login: Cyberavater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well actually nix doesn't contain all the packages, please check again 

>This package actually includes intel-opencl-icd, intel-level-zero-gpu and intel-gmmlib. They're not found in Nix packages. You can find intel-gmmlib on Nix but that is very old.

Also, after installing only this I can't verify my GPU as I can on Ubuntu after installing from their repo check here

https://www.intel.com/content/www/us/en/docs/oneapi/installation-guide-linux/2023-2/configure-wsl-2-for-gpu-workflows.html

>clinfo

Why do I say "This package actually includes intel-opencl-icd, intel-level-zero-gpu and intel-gmmlib."
Check here:
https://github.com/intel/compute-runtime/releases/tag/23.30.26918.9
