From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval check not catching certain eval errors
Date: Fri, 30 Oct 2026 03:24:04 +0000
Message-ID: <397184.c6514182240@nixpkgs.nixlore.dev>
In-Reply-To: <397184@nixpkgs.nixlore.dev>
References: <397184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397184#issuecomment-6514182240
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Use `abort` with `nix-build ci -A eval.full` :)

This is also how https://github.com/NixOS/nixpkgs/blob/50878700a196b2f982e38396e5a297bea1879cbc/pkgs/top-level/config.nix#L61-L87 is implemented
