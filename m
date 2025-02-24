From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnucash
Date: Mon, 24 Feb 2025 17:23:16 +0000
Message-ID: <384600.c2679161707@nixpkgs.nixlore.dev>
In-Reply-To: <384600@nixpkgs.nixlore.dev>
References: <384600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384600#issuecomment-2679161707
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/384732 is a very similar build failure of OpenTTD and was fixed by adding a patch to make it build with ICU 76 in https://github.com/NixOS/nixpkgs/pull/384511.

For GnuCash this would be https://bugs.gnucash.org/show_bug.cgi?id=799480, which was fixed by https://github.com/Gnucash/gnucash/commit/579eed1facc0f7834ea70b1a342ebca0f125d788.
