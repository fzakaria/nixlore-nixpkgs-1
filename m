From: "jhargraveiii" <jhargraveiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudaPackages.tensorrt
Date: Sat, 15 Feb 2025 18:42:13 +0000
Message-ID: <382169.c2661041184@nixpkgs.nixlore.dev>
In-Reply-To: <382169@nixpkgs.nixlore.dev>
References: <382169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382169#issuecomment-2661041184
X-GitHub-Login: jhargraveiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@osbm  Ah yes, sorry should have included that step. You must manually download the tar ball and install it as described:

`nix-store --add-fixed sha256 TensorRT-10.3.0.26.Linux.x86_64-gnu.cuda-12.5.tar.gz`
