From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.async-cache: refactor
Date: Tue, 31 Dec 2024 02:27:34 +0000
Message-ID: <369425.c2566080163@nixpkgs.nixlore.dev>
In-Reply-To: <369425@nixpkgs.nixlore.dev>
References: <369425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369425#issuecomment-2566080163
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isponsorblocktv breakage is due to upstream breakage in tree-sitter (we need to pull in https://github.com/tree-sitter/py-tree-sitter/commit/a85342e16d28c78a1cf1e14c74f4598cd2a5f3e0)

LGTM, thanks for the fixup!
