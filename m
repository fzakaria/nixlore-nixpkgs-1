From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] cyberchef: remove with lib; add binary and desktop item
Date: Wed, 25 Jun 2025 03:29:36 +0000
Message-ID: <419579.c3002803710@nixpkgs.nixlore.dev>
In-Reply-To: <419579@nixpkgs.nixlore.dev>
References: <419579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419579#issuecomment-3002803710
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted above, the cherry-pick check fails because 35afa678399584d89b6d586e7e34fff25995cfa0 is not a cherry-pick (there are many other unrelated files in that commit).
