From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ledger-autosync: fix build with Python 3.12 and don't propagate ledger and hledger
Date: Mon, 12 Aug 2024 18:44:28 +0000
Message-ID: <334202.c2284685933@nixpkgs.nixlore.dev>
In-Reply-To: <334202@nixpkgs.nixlore.dev>
References: <334202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334202#issuecomment-2284685933
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do we need 3.11 for here? Upstream doesn’t actually mention nose at all, so I was hoping we could keep this running on 3.12 and move it over to `pytestCheckHook`.
