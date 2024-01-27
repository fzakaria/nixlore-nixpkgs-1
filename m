From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-llvm-translator: cherry-pick a patch to fix build with latest spirv-headers
Date: Sat, 27 Jan 2024 20:04:47 +0000
Message-ID: <282006.c1913321213@nixpkgs.nixlore.dev>
In-Reply-To: <282006@nixpkgs.nixlore.dev>
References: <282006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282006#issuecomment-1913321213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that patch only required for a specific LLVM version or starting from a version? It doesn't apply when using the llvm 14 branch and through that breaks intel-graphics-compiler and intel-compute-runtime.
