From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] google-chrome: 124.0.6367.118 -> 124.0.6367.201
Date: Sat, 11 May 2024 02:07:13 +0000
Message-ID: <310693.c2105454602@nixpkgs.nixlore.dev>
In-Reply-To: <310693@nixpkgs.nixlore.dev>
References: <310693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310693#issuecomment-2105454602
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on `release-23.11`.

Please wait for ofborg next time.
Ofborg is there to prevent issues like that.

Needs partial revert or #302641.

I lean towards #302641.

PS: Please also don't forget to delete the backport branches
