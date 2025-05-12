From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages: introduce and use cudaLib
Date: Mon, 12 May 2025 20:11:58 +0000
Message-ID: <406531.c2873856529@nixpkgs.nixlore.dev>
In-Reply-To: <406531@nixpkgs.nixlore.dev>
References: <406531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406531#issuecomment-2873856529
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:

- rebased on master after #406545 was merged
- added `cudaLib.utils.allowUnfreeCudaPredicate`
- added commit for tree-wide changes to update usage of `cudaPackages.flags`
