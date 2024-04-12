From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 06:45:25 +0000
Message-ID: <302489.c2051095348@nixpkgs.nixlore.dev>
In-Reply-To: <302489@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#issuecomment-2051095348
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like reverting [llvm/llvm-project@19268ac](https://github.com/llvm/llvm-project/commit/19268ac55106834701b1c41acded4d413a3502e9) fixes the issue.

Ok, then maybe since this PR is a bit behind, we move it to a known working commit that is still very recent?

Edit: oh, that's simple enough for a patch.
