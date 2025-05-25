From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cynthion: 0.1.8 -> 0.2.0
Date: Sun, 25 May 2025 21:56:31 +0000
Message-ID: <409309.c2908109877@nixpkgs.nixlore.dev>
In-Reply-To: <409309@nixpkgs.nixlore.dev>
References: <409309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409309#issuecomment-2908109877
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld Those modules are optional and not essential to cynthion's core functionality. They’re wrapped in try/except blocks to allow compatibility with the different [hardware revisions](https://github.com/greatscottgadgets/cynthion/tree/main/cynthion/python/src/gateware/platform) cynthion supports.
