From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghdl-llvm
Date: Sat, 09 Dec 2023 01:19:24 +0000
Message-ID: <272877.c1848068042@nixpkgs.nixlore.dev>
In-Reply-To: <272877@nixpkgs.nixlore.dev>
References: <272877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272877#issuecomment-1848068042
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: caused because last supported version for 3.0.0 is llvm 15: https://github.com/ghdl/ghdl/blob/v3.0.0/configure#L317

Should be easy enough to fix, thanks for reporting.
