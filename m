From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.cli.escapeShellArg{,s}: Only escape when necessary
Date: Sat, 10 Aug 2024 20:15:04 +0000
Message-ID: <333744.c2282266537@nixpkgs.nixlore.dev>
In-Reply-To: <333744@nixpkgs.nixlore.dev>
References: <333744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333744#issuecomment-2282266537
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also a minor nit for the commit message: This function is not in `lib.cli` but rather `lib.strings` (though it really should be in the former).
