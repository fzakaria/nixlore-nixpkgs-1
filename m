From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Wed, 02 Oct 2024 17:37:24 +0000
Message-ID: <345965.c2389241184@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2389241184
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was fixed in #345767, but it will come back again the next time the luarocks package updater is executed. It keeps resetting it back to the broken hash.

I don't think we should close this issue until it's fixed in the updater.
