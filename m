From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: bump the default 11 -> 12
Date: Sat, 25 Nov 2023 18:16:21 +0000
Message-ID: <269639.c1826391029@nixpkgs.nixlore.dev>
In-Reply-To: <269639@nixpkgs.nixlore.dev>
References: <269639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269639#issuecomment-1826391029
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TF seems to have [introduced CUDA 12 support](https://github.com/tensorflow/tensorflow/commit/3de44168950a5972ba4cfa7e3c6cbf4cffa67fe6) in version 2.15.0, so if we upgrade TF we can likely get rid of `cudaPackagesGoogle`. I'm guessing that JAX's CUDA support is constrained by XLA/TF.

Completing a TF upgrade should not be a blocker for this PR IMHO, but just wanted to note that for future work.
