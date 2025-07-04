From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: split package in dev, man and out outputs and fix cross compilation
Date: Fri, 04 Jul 2025 16:07:51 +0000
Message-ID: <393247.r2987761772@nixpkgs.nixlore.dev>
In-Reply-To: <393247@nixpkgs.nixlore.dev>
References: <393247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393247#pullrequestreview-2987761772
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you please split the changes into commits as logical units? splitting outputs, refactoring and fixing cross compilation are 3 very different things, that would be much easier to review in pieces.
