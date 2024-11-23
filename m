From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] postgresql: add new feature options
Date: Sat, 23 Nov 2024 16:15:46 +0000
Message-ID: <358238.c2495527590@nixpkgs.nixlore.dev>
In-Reply-To: <358238@nixpkgs.nixlore.dev>
References: <358238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358238#issuecomment-2495527590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This gives me a different derivation than on the merge-base with master. I'm pretty sure this is because the order of `buildInputs` is different

Ah, good catch. I wasn't 100% sure and wanted to let ofborg tell me about that. But you are quicker than ofborg is. ;)

> [1] Kinda sucks that ofborg got even slower so I have to de facto do those checks on my again 🙄

Yeah, it's so annoying currently.. most of my PRs are waiting for OfBorg multiple days. The feedback cycle is soo slow.
