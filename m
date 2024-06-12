From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 15:17:34 +0000
Message-ID: <319304.c2163303980@nixpkgs.nixlore.dev>
In-Reply-To: <319304@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#issuecomment-2163303980
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are already there actually.

Yes, it actually works fine for now. I'm not sure which packages propagate them, however, if they stop providing them, `open-webui` will be broken.
I have seen many PRs like "add missing dependencies".
