From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Mon, 12 Aug 2024 20:13:55 +0000
Message-ID: <333086.r2233931102@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#pullrequestreview-2233931102
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All seems to work, but I think before the rebase you also had added `distutils` to the `checkInputs` - it seems that is not necessary, but why was it there before?

Reviewed-by: SFrijters <SFrijters@users.noreply.github.com>
