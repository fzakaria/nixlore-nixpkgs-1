From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulk_extractor: init at 2.0.6
Date: Mon, 22 Jan 2024 01:01:51 +0000
Message-ID: <277945.c1902842615@nixpkgs.nixlore.dev>
In-Reply-To: <277945@nixpkgs.nixlore.dev>
References: <277945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277945#issuecomment-1902842615
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably due to the note I mentioned in the comment about licenses. [`with ...;` statements can behave a bit unintuitively](https://nixos.wiki/wiki/Nix_Language_Quirks), and I think we might've included `openssl` the package in `meta.licenses`, rather than `openssl` the license.
