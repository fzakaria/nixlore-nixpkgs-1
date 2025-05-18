From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvim-treesitter: use buildEnv to reduce rtp pollution
Date: Sun, 18 May 2025 18:59:16 +0000
Message-ID: <408432.c2889153886@nixpkgs.nixlore.dev>
In-Reply-To: <408432@nixpkgs.nixlore.dev>
References: <408432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408432#issuecomment-2889153886
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the parsers and everything with tree-sitter works with this. but it still has the issues with dependencies (attempting to be fixed in #355680)

edit: thought about it more, this by itself isn't gonna work with `dependencies`
