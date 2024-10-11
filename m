From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{17,18,git}.compiler-rt: revert to dynamic checks on older SDKs
Date: Fri, 11 Oct 2024 23:19:25 +0000
Message-ID: <309385.c2408229812@nixpkgs.nixlore.dev>
In-Reply-To: <309385@nixpkgs.nixlore.dev>
References: <309385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309385#issuecomment-2408229812
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we won’t need this since we’re bumping the required macOS version in the same release we bump to LLVM 19 – please re‐open if I’m wrong.
