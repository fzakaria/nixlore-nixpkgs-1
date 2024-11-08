From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Fri, 08 Nov 2024 19:27:00 +0000
Message-ID: <348568.c2465594618@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2465594618
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this rebuilds all of Haskell on AArch64, which is weird as I don’t think our default GHC version should be using LLVM 12?

Since we’re landing `haskell-updates` in `staging-next` anyway and this is the last 24.11-pre cycle, I think it would be fine to rebase on `staging-next` and land it there.
