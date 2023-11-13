From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Mon, 13 Nov 2023 15:17:33 +0000
Message-ID: <267209.c1808360772@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1808360772
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @RaitoBezarius
Since you're on the LLVM team and this is using the cross-compiling solution from LLVM 16, if you have time I'd appreciate it if you looked over ``openai-triton-llvm`` and just made sure everything is happening like it should.
I haven't done much with cross-compilation.
