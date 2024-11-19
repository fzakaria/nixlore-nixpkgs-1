From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs_{18,20}: fix build with LLVM 19
Date: Tue, 19 Nov 2024 23:59:08 +0000
Message-ID: <356408.c2487008083@nixpkgs.nixlore.dev>
In-Reply-To: <356408@nixpkgs.nixlore.dev>
References: <356408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356408#issuecomment-2487008083
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I see that V8 has its own vendored version, separate from the one Node.js uses. I think `--shared-zlib` only affects Node.js own code, not V8's. There's an open issue for it, but it's quite old: https://github.com/nodejs/node/issues/33848
