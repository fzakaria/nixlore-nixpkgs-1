From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.buildRustPackage: integrate cargo-c
Date: Mon, 24 Mar 2025 09:55:04 +0000
Message-ID: <390528.c2747524626@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528#issuecomment-2747524626
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to see this as its own set of hooks that can be included in packages as needed, rather than extending buildRustPackage to handle this.  buildRustPackage isn't a great interface, because it can't be composed with similar functions for other languages like hooks can, and I would like it to slowly stop being necessary.
