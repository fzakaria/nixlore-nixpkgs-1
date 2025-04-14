From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cuda_nvprof: missing nvprof.lib in rpath of nvprof and children processes
Date: Mon, 14 Apr 2025 18:39:46 +0000
Message-ID: <342553.c2802615138@nixpkgs.nixlore.dev>
In-Reply-To: <342553@nixpkgs.nixlore.dev>
References: <342553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342553#issuecomment-2802615138
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nfroger thanks for opening this issue, setting `LD_LIBRARY_PATH` works for me! One minor point: your message mistakenly says `cuda_packages` instead of `cudaPackages` in a few places; you should edit it to avoid confusing folks like me who copy-paste from it.
