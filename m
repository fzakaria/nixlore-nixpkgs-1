From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.miniupnpc: fix build
Date: Mon, 10 Feb 2025 23:18:39 +0000
Message-ID: <381015.r2607390089@nixpkgs.nixlore.dev>
In-Reply-To: <381015@nixpkgs.nixlore.dev>
References: <381015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381015#pullrequestreview-2607390089
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, can confirm that build was failing and is now building after this change. I would maybe recommend adding a comment that the patch can be removed once 2.3.1 is released.

Reviewed-by: Erethon <Erethon@users.noreply.github.com>
