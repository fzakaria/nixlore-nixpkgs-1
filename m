From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sat, 04 Jan 2025 23:35:39 +0000
Message-ID: <370992.r2530803351@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#pullrequestreview-2530803351
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested cross riscv64 and native compilation on x86_64- and aarch64-linux, thanks for the fix!

I'm not that knowledgeable with cross compilation, no objection about the changes.

Checking native compilation on darwin wouldn't hurt.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
