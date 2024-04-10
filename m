From: "hzfsls" <hzfsls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nccl-2.20.5` build failure on x86_64-linux as of `0c165dec`
Date: Wed, 10 Apr 2024 18:49:25 +0000
Message-ID: <302701.c2048221722@nixpkgs.nixlore.dev>
In-Reply-To: <302701@nixpkgs.nixlore.dev>
References: <302701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302701#issuecomment-2048221722
X-GitHub-Login: hzfsls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered the same issue. `cudaPackages.nccl` from unstable channel fails to build currently(I'm sure it can be successfully built 4-5 days ago).
