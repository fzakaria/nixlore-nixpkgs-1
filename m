From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/public-inbox: fix test by creating Gitolite repositories
Date: Tue, 14 Jan 2025 09:00:21 +0000
Message-ID: <373522.r2549139021@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522#pullrequestreview-2549139021
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I do wonder if it would be simpler to just use bare git repos that we could `git init` than using gitolite at all in this test, but if this makes it work again it's fine.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
