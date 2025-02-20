From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 21:01:31 +0000
Message-ID: <383387.c2672670867@nixpkgs.nixlore.dev>
In-Reply-To: <383387@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#issuecomment-2672670867
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have simplified the changes somehow in 21862634ccc7f2453cad20ea2c354f4539d90e13:
- removed the cross-compilation fixes
- used fetchpatch to apply the patch
- refactor cmakeFlagsCudaArchitectures and cmakeFlagsRocmTargets

I also tested that everything compiles just nice on all 4 platforms: linux-x86_64 linux-aarch64 darwin-x86_64 darwin-aarch64

I will now compile cuda and rocm on linux-x86_64 and merge if everything is OK

Thank you!
