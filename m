From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.fastapi: fix name clash with fastapi-cli
Date: Wed, 04 Sep 2024 23:46:59 +0000
Message-ID: <338952.c2330334400@nixpkgs.nixlore.dev>
In-Reply-To: <338952@nixpkgs.nixlore.dev>
References: <338952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338952#issuecomment-2330334400
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding `meta.priority = 10` to `fastapi-cli`?
