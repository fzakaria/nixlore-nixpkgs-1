From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix "list contains" check
Date: Sun, 08 Dec 2024 15:35:54 +0000
Message-ID: <363191.c2526183920@nixpkgs.nixlore.dev>
In-Reply-To: <363191@nixpkgs.nixlore.dev>
References: <363191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363191#issuecomment-2526183920
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! What did you use to find these, and do you suspect there are more?

I used `rg '\*" \$[^"]+ "\*'`. The other matches were OK.

Now that you asked, I tried two asymmetric variants, too:
- `rg '\*" \$[^"]+"'`
- `rg '"\$[^"]+ "\*'`

This brought up one more case that wasn't broken but could be simplified. All others seem to be fine.
