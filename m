From: "typedrat" <typedrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nototools: move to top-level
Date: Wed, 28 May 2025 20:01:58 +0000
Message-ID: <410417.c2917470529@nixpkgs.nixlore.dev>
In-Reply-To: <410417@nixpkgs.nixlore.dev>
References: <410417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410417#issuecomment-2917470529
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks anything that uses `nototools` as a library and not just an executable -- a niche case to be sure, but something that does actually exist in practice, such as in [samuelngs/apple-emoji-linux](https://github.com/samuelngs/apple-emoji-linux/blob/0bb40018cde0f17d711f3fe3b18d1da8d0cf6f82/add_aliases.py#L25).
