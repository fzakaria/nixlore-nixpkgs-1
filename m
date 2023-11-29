From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter-book: Default template build fails
Date: Wed, 29 Nov 2023 12:26:18 +0000
Message-ID: <270728.c1831800190@nixpkgs.nixlore.dev>
In-Reply-To: <270728@nixpkgs.nixlore.dev>
References: <270728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270728#issuecomment-1831800190
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective, since `jupyter-book` uses `shutil.copy` to copy the template with permissions, it is read-only and `jupyter-book create` fails.
https://github.com/executablebooks/jupyter-book/blob/04b7b65485de989baba495a456d9f619dded44d6/jupyter_book/cli/main.py#L329-L334
