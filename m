From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluespec: Install `showrules`
Date: Thu, 20 Mar 2025 02:09:18 +0000
Message-ID: <391335.c2738875512@nixpkgs.nixlore.dev>
In-Reply-To: <391335@nixpkgs.nixlore.dev>
References: <391335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391335#issuecomment-2738875512
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix `smoke-test` on darwin (needs cctools strip instead of llvm-strip) and try to fix `test-suite` on both in a new PR

Built both darwin's on the community box
