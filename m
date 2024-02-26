From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: determine native-bignum GHCs via excludes
Date: Mon, 26 Feb 2024 11:21:49 +0000
Message-ID: <289070.c1963906212@nixpkgs.nixlore.dev>
In-Reply-To: <289070@nixpkgs.nixlore.dev>
References: <289070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289070#issuecomment-1963906212
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Especially now we will see a test failure if we forget to exclude something instead of not noticing if we forgot to include something.
