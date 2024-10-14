From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Mon, 14 Oct 2024 22:43:24 +0000
Message-ID: <305146.c2412462220@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2412462220
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing LLVM 12 requires removing GHC 8.10.7 (or at least the aarch64 backend).

Breaking aarch64 support doesn't sound fun, idk what I use on aarch64-linux myself or others that relies on GHC 8.10 but it still probably hurts.
