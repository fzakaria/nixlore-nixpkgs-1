From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update moto and dependency py-partiql-parser to latest versions
Date: Mon, 27 Nov 2023 23:27:29 +0000
Message-ID: <269922.c1828798073@nixpkgs.nixlore.dev>
In-Reply-To: <269922@nixpkgs.nixlore.dev>
References: <269922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269922#issuecomment-1828798073
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, while the rebuild count is high, these are mostly tiny rebuilds (Python packages), and a whole nixpkgs-review run took only 25min here. I'd suggest staying on master and not retargeting to staging. Many of the rebuilds are also broken at head, fwiw.

Following this rationale.
