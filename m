From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-branchless: 0.9.0 -> 0.10.0 & fix build
Date: Tue, 15 Oct 2024 14:20:18 +0000
Message-ID: <342278.r2369523044@nixpkgs.nixlore.dev>
In-Reply-To: <342278@nixpkgs.nixlore.dev>
References: <342278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342278#pullrequestreview-2369523044
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It's really unfortunate that so many tests fail. Maybe it might even be better to just `doCheck = false;`

Reviewed-by: hmenke <hmenke@users.noreply.github.com>
