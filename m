From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 29 Jan 2025 09:38:01 +0000
Message-ID: <377469.c2621131396@nixpkgs.nixlore.dev>
In-Reply-To: <377469@nixpkgs.nixlore.dev>
References: <377469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377469#issuecomment-2621131396
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a regression introduced by #323869, I will review the PR when I can but I think they need to be aware of the freestanding toolchain use case of clang --target
