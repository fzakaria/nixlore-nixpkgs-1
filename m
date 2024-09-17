From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Tue, 17 Sep 2024 23:09:19 +0000
Message-ID: <341087.c2357120817@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2357120817
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, sounds reasonable. We’re going to bump to 19 on ~all platforms after 24.11 is branched off, at which point we should unpin this, but I would suggest using `clang18Stdenv` for now. `llvmPackages_latest` won’t work as we don’t use aliases in‐tree. (Not sure what the difference between `clang18Stdenv` and `llvmPackages_18.stdenv` is…)
