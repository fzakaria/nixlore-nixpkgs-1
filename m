From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scion: vmTest should fail if certs expire
Date: Sun, 15 Sep 2024 17:12:45 +0000
Message-ID: <342107.r2305439365@nixpkgs.nixlore.dev>
In-Reply-To: <342107@nixpkgs.nixlore.dev>
References: <342107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342107#pullrequestreview-2305439365
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would say the timeout of `10` might be a little low, since you could imagine slower and more loaded systems taking more time. I think I put the timeout of 100 there because Hydra was this slow when running the tests. Best to keep it high.
