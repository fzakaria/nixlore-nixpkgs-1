From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq-lsp: 0.1.9 -> 0.1.10
Date: Tue, 17 Dec 2024 17:41:33 +0000
Message-ID: <365659.c2549145669@nixpkgs.nixlore.dev>
In-Reply-To: <365659@nixpkgs.nixlore.dev>
References: <365659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365659#issuecomment-2549145669
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the binary and it works with Neovim; however, `jq-lsp --version` will now always print `(devel)` instead of the version provided via ldflags.
Obviously this is not a pressing issue, but it might make it harder for the upstream maintainers to work with bug reports. So I opened an issue there: https://github.com/wader/jq-lsp/issues/36.
