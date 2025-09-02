From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] meshlab{,-unstable}: add darwin support
Date: Tue, 02 Sep 2025 06:06:35 +0000
Message-ID: <396295.c3243899916@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295#issuecomment-3243899916
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The build failed due to the sandbox on Darwin. QT applications on Darwin require a sandbox profile, which blocks the sandboxed build. I was able to build the application before, ~~but unfortunately it’s not easy to build again today since the LLVM cache is missing.~~
