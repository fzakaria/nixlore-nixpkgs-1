From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add Silvermont support, remove incorrect AES support
Date: Mon, 25 Nov 2024 18:12:14 +0000
Message-ID: <355127.r2459305801@nixpkgs.nixlore.dev>
In-Reply-To: <355127@nixpkgs.nixlore.dev>
References: <355127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355127#pullrequestreview-2459305801
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I took a look through https://github.com/llvm/llvm-project/blob/main/llvm/lib/Target/X86/X86.td, which is clang's source of truth about these sorts of things, and it corroborates this PR.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
