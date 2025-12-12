From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Fri, 12 Dec 2025 19:49:07 +0000
Message-ID: <408414.c3647918049@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-3647918049
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  The build logs a warning if there's a version declared in the tree-sitter metadata that differs from this

Not sure I understand, what do you mean by metadata, `grammar-sources.nix` ? or said otherwise when would that happen ? i wouldn't dwell on the warning for now. If it becomes annoying it could be removed later. The improvements here are already substantial.
