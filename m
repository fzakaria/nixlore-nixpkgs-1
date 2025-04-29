From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-grammars: fix dynamic linker cannot find `parser` on darwin
Date: Tue, 29 Apr 2025 19:15:06 +0000
Message-ID: <402872.c2839953452@nixpkgs.nixlore.dev>
In-Reply-To: <402872@nixpkgs.nixlore.dev>
References: <402872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402872#issuecomment-2839953452
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we'll ever get CI results for the platforms in question. We'll have to keep relying on scream tests for the time being.
