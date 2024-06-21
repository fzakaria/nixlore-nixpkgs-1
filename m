From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Fri, 21 Jun 2024 13:51:01 +0000
Message-ID: <296737.c2182796914@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2182796914
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also just stumbled upon this issue and I do get the exact same hash mismatch as @phiadaarr :

Well, my only hypothesis is that the bazel dependencies derivation is nothing more than non-deterministic :'(
