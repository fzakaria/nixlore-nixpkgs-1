From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Babeltrace updates and Python modules
Date: Fri, 10 May 2024 18:19:48 +0000
Message-ID: <285681.c2105070970@nixpkgs.nixlore.dev>
In-Reply-To: <285681@nixpkgs.nixlore.dev>
References: <285681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285681#issuecomment-2105070970
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I created a draft PR from my branch and run `nixpkgs-review` on it. Results are [here](https://github.com/NixOS/nixpkgs/pull/310617#issuecomment-2104810615). Only 3 packages fail, all due to a failure in `python3Packages.torchWithRocm`. However, this seems to be caused by non-reproducibility of the package. `nix build --rebuild .#python3Packages.torchWithRocm` complains about non-reproducibility and I can build the package on another system even with this PR.
