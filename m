From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: 6.0 -> 8.0
Date: Sun, 01 Dec 2024 19:24:00 +0000
Message-ID: <343429.c2510217050@nixpkgs.nixlore.dev>
In-Reply-To: <343429@nixpkgs.nixlore.dev>
References: <343429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343429#issuecomment-2510217050
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was designed specifically to handle git dependencies, you just need to rebase your PR.

Yeah you're right, pulled master and didn't actually rebase this branch 🤦‍♂️

Edit: And I would have realised this mistake if I had actually used `fetchCargoVendor` when trying... sigh.
