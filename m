From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{20,21,git}.compiler-rt: no fmv on aarch64 without libc
Date: Thu, 31 Jul 2025 16:28:04 +0000
Message-ID: <409265.c3140589672@nixpkgs.nixlore.dev>
In-Reply-To: <409265@nixpkgs.nixlore.dev>
References: <409265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409265#issuecomment-3140589672
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like setting `COMPILER_RT_DISABLE_AARCH64_FMV` is a better non-linux specific way forward here.

Done and I've verified this to work correctly, it was blocking me for testing #429745 & #402198 since compiler-rt was failing. This should be gtg now, I'll merge once this gets approved.
