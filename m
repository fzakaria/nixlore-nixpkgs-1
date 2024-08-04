From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: use runCommand instead of phases
Date: Sun, 04 Aug 2024 22:30:04 +0000
Message-ID: <296645.c2267810784@nixpkgs.nixlore.dev>
In-Reply-To: <296645@nixpkgs.nixlore.dev>
References: <296645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296645#issuecomment-2267810784
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you are right. This could be a breaking change to existing shells.

I tested it and I see nothing wrong with it.
