From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: generalize and refactor setup hooks
Date: Fri, 19 Jan 2024 11:29:29 +0000
Message-ID: <281576.rc1458842907@nixpkgs.nixlore.dev>
In-Reply-To: <281576.rc1457602266@nixpkgs.nixlore.dev>
References: <281576@nixpkgs.nixlore.dev> <281576.rc1457602266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281576#discussion_r1458842907
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh b/pkgs/development/cuda-modules/setup-hooks/auto-fix-elf-files.sh

I just asked! In the meantime, I did a nixpkgs large search to look for `\w+hooks`, but I can't see any package or even a package set that defines its own new category of hooks like this. It seems all hooks are the ones from stdenv defined and declared in the stdenv's `setup.sh` during bootstrap. So I don't know if it's idiomatic to come up with such a `fixupDynamicElfHooks`.
