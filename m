From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Mon, 17 Jun 2024 12:31:48 +0000
Message-ID: <296737.c2173276934@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2173276934
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone,

sorry to reactivate this issue but if I check out the current master branch 219bc27bcfeaa0c0cc9627a8fe651d33d8da9c9a and run `nix-build -A python3Packages.jaxlibWithCuda`, I end up with the same error as above (just with different hashes).

Can anyone reproduce this behaviour?
