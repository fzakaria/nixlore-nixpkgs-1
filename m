From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scion: vmTest should fail if certs expire
Date: Sun, 15 Sep 2024 17:15:02 +0000
Message-ID: <342107.c2351684232@nixpkgs.nixlore.dev>
In-Reply-To: <342107@nixpkgs.nixlore.dev>
References: <342107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342107#issuecomment-2351684232
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say the timeout of `10` might be a little low, since you could imagine slower and more loaded systems taking more time. I think I put the timeout of 100 there because Hydra was this slow when running the tests. Best to keep it high.

Yep makes sense, left over from my own testing to see the failure quickly.
