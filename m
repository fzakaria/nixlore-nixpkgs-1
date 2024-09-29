From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sun, 29 Sep 2024 03:50:04 +0000
Message-ID: <345140.c2381094748@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2381094748
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a useability standpoint, I think this is in pretty good shape. Generally seems to be working as expected out of the box. Maybe we should add some default R/python/quarto, but I also think letting the user install only what they need is fine too. Maybe if we add a `positronWrapper` later, it would add some of these defaults?

I'll mark this as ready for review soon if there's no other feedback.
