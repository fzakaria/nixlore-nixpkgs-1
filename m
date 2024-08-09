From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Fri, 09 Aug 2024 07:59:54 +0000
Message-ID: <332957.c2277382258@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2277382258
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

staging-next now has Rust 1.80.1.  This fixes false positives in the dead_code lint, which IIRC broke 1-2 packages.  If that's the reason your package was broken, maybe it's fine now.  (But this doesn't change things for the majority of affected packages that need to update their time crate — that change isn't going away.)
