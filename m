From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.tensorflowWithCuda
Date: Mon, 24 Jun 2024 02:28:19 +0000
Message-ID: <317090.c2185471912@nixpkgs.nixlore.dev>
In-Reply-To: <317090@nixpkgs.nixlore.dev>
References: <317090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317090#issuecomment-2185471912
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried using both `tensorflowWithCuda` and `tensorflow-bin` and nothing worked. `tensorflowWithCuda` failed to compile altogether, throwing a hash mismatch error when building through bazel, and `tensorflow-bin` just couldn't find or load CUDA drivers.

I have ensured that my system is set up correctly, as running `pytorchWithCuda` works perfectly and can also detect my GPU without issues. I have also tried running a demo script and used `nvidia-smi` to confirm that my GPU is, in fact, being used.
