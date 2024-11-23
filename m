From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_pandoc_3.1.11.1_=E2=86=92_3.5?=
Date: Sat, 23 Nov 2024 17:09:55 +0000
Message-ID: <348028.c2495543445@nixpkgs.nixlore.dev>
In-Reply-To: <348028@nixpkgs.nixlore.dev>
References: <348028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348028#issuecomment-2495543445
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to make an exception here?

You wouldn't want to do such manual work for the bulk of the haskellPackages, I'm fully with you there, but pandoc aint no obscure library that people use indirectly at best; it's an extremely widely-used CLI tool.

I'm sure there's only a handful of packages where this applies (shellcheck and git-annex come to mind) but that's a rather bounded set, so there isn't a great risk of exploding maintenance overhead.
