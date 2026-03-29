From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Sun, 29 Mar 2026 14:56:05 +0000
Message-ID: <333546.c4150318856@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-4150318856
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, this PR has been sitting for almost 2 years, so I decided to give it another go

I dropped `xcbuild` entirely and switched to compiling everything directly with swiftc/clang. It compiles and runs without issues in my testing so far

Would appreciate extra eyes and testing from others too!

cc @NixOS/darwin-maintainers
