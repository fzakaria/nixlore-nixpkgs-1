From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on other platforms
Date: Fri, 24 May 2024 10:08:37 +0000
Message-ID: <312617.c2129156573@nixpkgs.nixlore.dev>
In-Reply-To: <312617@nixpkgs.nixlore.dev>
References: <312617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312617#issuecomment-2129156573
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Can you share what package you're building/on what host architecture?

I'm happy to look into the build issues but I'm having trouble reproducing; `pkgsLLVM.llvmPackages_18.compiler-rt` builds fine for me (on `x86_64-linux` with this PR and #312981 applied).

----

EDIT: I do run into linker errors when building `pkgsLLVM.llvmPackages_18.libcxx`; is this what you were seeing?
> x86_64-unknown-linux-gnu-ld: error: undefined symbol: __divti3
