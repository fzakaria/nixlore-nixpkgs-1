From: "Luk45135" <Luk45135@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Sun, 12 May 2024 10:56:29 +0000
Message-ID: <310914.c2106206343@nixpkgs.nixlore.dev>
In-Reply-To: <310914@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#issuecomment-2106206343
X-GitHub-Login: Luk45135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A hash mismatch? Now that is _very_ odd. That means upstream is now delivering a different binary compared to before which is generally a pretty bad sign — if they can just change it willy-nilly, it potentially opens up downstream users for supply chain attacks. Bit hyperbolical, but it could happen.

But isn't that always the case if it's not hosted on github. They can just change what binary is behind that link (and even if it is open source the maintainers would have to read every commit to verify that there is no malware which just isn't feasible.) Isn't that the reason we have this system to verify the hash before installing in the first place? Even then it's possible to change the binary without us knowing with a hash collision attack. To completely alleviate this issue we would have to host every binary on our own, which also isn't feasible without major server costs. I think this way of doing things is just the tradeoff we have landed on. 
But i do think that it's odd that they changed the binary that's behind the link.
