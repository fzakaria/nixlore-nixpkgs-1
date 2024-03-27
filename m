From: "lromor" <lromor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.jaxlibWithCuda`
Date: Wed, 27 Mar 2024 20:50:27 +0000
Message-ID: <296737.c2023961366@nixpkgs.nixlore.dev>
In-Reply-To: <296737@nixpkgs.nixlore.dev>
References: <296737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296737#issuecomment-2023961366
X-GitHub-Login: lromor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm also having the same issue with same hash mismatch. I tested the build on two different systems. If you happen to have a system in which the build runs fine, would you mind sharing the `tar.gz` output of the derivation:
```
/nix/store/spw4qzg6q9a419f3brv730szykkgfv5c-bazel-build-jaxlib-0.4.24.drv
```
so I can diff it? I could also send you mine.
