From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 0.9 -> 1.0
Date: Tue, 09 Apr 2024 04:16:01 +0000
Message-ID: <284865.c2044119477@nixpkgs.nixlore.dev>
In-Reply-To: <284865@nixpkgs.nixlore.dev>
References: <284865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284865#issuecomment-2044119477
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `useLLVMLibcxx` doesn't look so good on Linux.

What if we replaced `x86_64-unknown-linux-gnu` with `${stdenv.hostPlatform.config}` in the expression, while keeping `useLLVMLibcxx` disabled on Linux?
