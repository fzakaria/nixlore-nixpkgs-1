From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Wed, 24 Jul 2024 18:30:14 +0000
Message-ID: <297144.c2248659575@nixpkgs.nixlore.dev>
In-Reply-To: <297144@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#issuecomment-2248659575
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy The remaining changes are due to `libcxx` on Linux changing in an intentional way, and I tried some things and they still built fine. (Last push is just a rename to make something clearer, no hashes should be changed.)

If you want to run another `nixpkgs-review`, I think this is ready!
