From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs_{18,20}: fix build with LLVM 19
Date: Sat, 16 Nov 2024 17:16:22 +0000
Message-ID: <356408.c2480671955@nixpkgs.nixlore.dev>
In-Reply-To: <356408@nixpkgs.nixlore.dev>
References: <356408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356408#issuecomment-2480671955
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They both build successfully, although I’d still like to understand the Zlib situation better and hopefully de‐vendor it instead if possible.

@aduh95 The V8 patches here might be worth considering for backporting to these Node releases.
