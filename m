From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.lang*: update
Date: Sat, 14 Sep 2024 23:52:08 +0000
Message-ID: <341921.c2351227712@nixpkgs.nixlore.dev>
In-Reply-To: <341921@nixpkgs.nixlore.dev>
References: <341921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341921#issuecomment-2351227712
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @natsukium do you want me to include [those changes](https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1724127611) ?

The langchain-sdk update script is deliberately small as very few things depend on it (basically just the cli). The langchain-core update script makes sense for everything else.
