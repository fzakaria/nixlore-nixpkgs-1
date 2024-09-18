From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] release-unfree: init
Date: Wed, 18 Sep 2024 17:44:28 +0000
Message-ID: <342529.c2359064577@nixpkgs.nixlore.dev>
In-Reply-To: <342529@nixpkgs.nixlore.dev>
References: <342529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342529#issuecomment-2359064577
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also an argument to make that setting NIXPKGS_ALLOW_UNFREE=1 isn't exactly the same as accepting the EULA.

It’s not enough. The EULA explicitly prohibits distributing binary versions that you compile at all, as nix-community is doing here. The violation isn’t only on the part of the end user.
