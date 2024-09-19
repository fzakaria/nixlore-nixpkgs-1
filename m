From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-plugins: pinned to nix 2.18
Date: Thu, 19 Sep 2024 15:24:57 +0000
Message-ID: <343043.c2361335597@nixpkgs.nixlore.dev>
In-Reply-To: <343043@nixpkgs.nixlore.dev>
References: <343043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343043#issuecomment-2361335597
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm to be clear this is not the current version of nix-plugins, it’s an old version. Once we have 2.24 back in we can bump nix-plugins without the pin, and in general I’d like to ensure nix-plugins is always built against whatever nixpkgs thinks of as `nix`. Is there a reason we can’t just keep this as-is? We already have the bump commit to rerevert once 2.24 is ready.
