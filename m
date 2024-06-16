From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: Fix compiler-rt missing sanitizers when using useLLVM
Date: Sun, 16 Jun 2024 13:06:30 +0000
Message-ID: <297144.c2171581433@nixpkgs.nixlore.dev>
In-Reply-To: <297144@nixpkgs.nixlore.dev>
References: <297144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297144#issuecomment-2171581433
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the fix and general approach. I note that nixpkgs LLVM has changed a fair amount, so this will need reimplementing. Thankfully, you should only need to implement it once for all LLVM versions, since they were made to share 'common' nixpkgs sources.
