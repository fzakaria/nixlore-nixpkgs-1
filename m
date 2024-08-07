From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Wed, 07 Aug 2024 11:12:40 +0000
Message-ID: <323927.c2273221610@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2273221610
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: This package depends on `tree-sitter-languages`, which was marked as broken in #332747 .
To make it work, please override `tree-sitter` as follows.

https://github.com/NixOS/nixpkgs/blob/b9f2737b66a9dff8f05d5f8c4b80e560bc69a050/pkgs/by-name/au/autotools-language-server/package.nix#L7-L12
