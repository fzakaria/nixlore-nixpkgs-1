From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Mon, 12 Aug 2024 15:01:07 +0000
Message-ID: <333700.r2233306331@nixpkgs.nixlore.dev>
In-Reply-To: <333700@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#pullrequestreview-2233306331
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I have found that `whatsie -b` displays the build date. It can be a bit problematic because it breaks reproducibility, since this build date is not fixed.
But, as I said before, for a first package let's not be so strict.

Besides,  LGeTM.

Result of `nixpkgs-review pr 333700` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- whatsie
