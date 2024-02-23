From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide (both nixpkgs-23.11 and nixpkgs-unstable) on x86_64-darwin
Date: Fri, 23 Feb 2024 09:52:37 +0000
Message-ID: <290611.c1961024692@nixpkgs.nixlore.dev>
In-Reply-To: <290611@nixpkgs.nixlore.dev>
References: <290611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290611#issuecomment-1961024692
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pitkling Could you possibly share your local logs, if they are different from the ones in Hydra? In Hydra, only jobs on darwin seem to fail, but I don't have a darwin platform.

@MultisampledNight Sure! See [here](https://gist.github.com/pitkling/d6018d67208498fd51793605e1f738cc) for the log file of building neovide 0.11.2 from nixpkgs-23.11 (via `nix develop nixpkgs#neovide` and `genericBuild`). As far as I can see, at least the first error message (`no matching function for call to 'min'`) is the same as in the log file from @n8henrie for neovide 0.12.2 and as in the hydra logs.
