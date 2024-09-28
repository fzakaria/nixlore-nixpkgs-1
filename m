From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: make symlinkJoin support pname+version alone
Date: Sat, 28 Sep 2024 00:12:07 +0000
Message-ID: <344645.c2380306365@nixpkgs.nixlore.dev>
In-Reply-To: <344645@nixpkgs.nixlore.dev>
References: <344645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344645#issuecomment-2380306365
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This confuses me, is there a negation missing or is there something I'm missing?

No, I think I'm the source of the issue: I didn't fully understand that getting `pname` and especially `version` into the resulting derivationArgs was a key goal of this patch.
