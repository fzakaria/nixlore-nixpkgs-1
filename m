From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update: Mistakenly alters `tag` when called via bulk update script
Date: Sat, 08 Feb 2025 01:57:02 +0000
Message-ID: <379898.c2644424263@nixpkgs.nixlore.dev>
In-Reply-To: <379898@nixpkgs.nixlore.dev>
References: <379898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379898#issuecomment-2644424263
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This affects packages that use a git fetcher for monorepos. I would assume they're not many beyond langchain, langgraph.

I'll write a bit of python to manage the update then. Thank you for the explanation.

Close this if you desire since it's mainly my issue. (@natsukium identified one more package that was affected, but I can't recall which it was.)
