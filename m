From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 08:47:29 +0000
Message-ID: <267247.c1825327061@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825327061
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional update: the build works, and the binary run without any `LD_LIBRARY_PATH` trickery when using `nix develop .#cudaPackages_12_0.saxpy --impure` and then calling to `genericBuid`. It also works when building from `nix-shell`, but for some reason, `nix-build` reports the error above.
