From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 08:53:40 +0000
Message-ID: <329074.c2242432480@nixpkgs.nixlore.dev>
In-Reply-To: <329074@nixpkgs.nixlore.dev>
References: <329074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074#issuecomment-2242432480
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll Test it this evening. The thought of the change was that the user did not need typescript multiple times. One in the nix store and one in node_modules. I'll also check if it prefers the project installation of typescript if the binary is included in the package. In my opinion the typescript version of the project should be always preferred as it needs to support the same set of Langauge features the compile toolchain supports. (Lsp and compiler should match)
