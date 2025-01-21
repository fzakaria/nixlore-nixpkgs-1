From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 21 Jan 2025 15:31:09 +0000
Message-ID: <365057.c2605052722@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2605052722
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the rust stuff a bit more so it's based on build and target not quite aligning which should match the cases for the LLVM hack. I've also got the bintools evaling to the same value before the changes so the rebuild counts for Darwin and Linux should be little.
