From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 1.1.0 -> 1.1.2
Date: Thu, 26 Sep 2024 05:38:52 +0000
Message-ID: <344532.c2375982171@nixpkgs.nixlore.dev>
In-Reply-To: <344532@nixpkgs.nixlore.dev>
References: <344532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344532#issuecomment-2375982171
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 344532` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package marked as broken and skipped:
> 132 packages failed to build:
> * nixVersions.latest
> * nixVersions.latest.dev
> * nixVersions.latest.doc
> * nixVersions.latest.man
> * nixVersions.nix_2_19
> * nixVersions.nix_2_19.dev
> * nixVersions.nix_2_19.doc
> * nixVersions.nix_2_19.man
> * nixVersions.nix_2_21
> * nixVersions.nix_2_21.dev
> * nixVersions.nix_2_21.doc
> * nixVersions.nix_2_21.man
> * nixVersions.nix_2_22
> * nixVersions.nix_2_22.dev
> * nixVersions.nix_2_22.doc
> * nixVersions.nix_2_22.man
> * nixVersions.nix_2_23
> * nixVersions.nix_2_23.dev
> * nixVersions.nix_2_23.doc
> * nixVersions.nix_2_23.man

> 28 packages built:
> * nixVersions.git
> * nixVersions.git.dev
> * nixVersions.git.doc
> * nixVersions.git.man
> * nixVersions.minimum
> * nixVersions.minimum.dev
> * nixVersions.minimum.doc
> * nixVersions.minimum.man
> * nixVersions.nix_2_20
> * nixVersions.nix_2_20.dev
> * nixVersions.nix_2_20.doc
> * nixVersions.nix_2_20.man

I find it odd that some nix versions succeeded and some failed. Are these failures reproducible for you? I wonder how the build log failure looks like.
