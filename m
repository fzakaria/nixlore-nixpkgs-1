From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sun, 21 Jul 2024 16:39:43 +0000
Message-ID: <326819.c2241707728@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2241707728
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically the same as in the previous comment. It seems that LLVM (and by extension, rustc) does not support generating shadow stack-compatible code on x86_64. I also built a Go program (lazygit), and have seen what I expected (works, but no shadow stack). I think this is good for the initial iteration now.
