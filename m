From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc902Binary: init at 9.0.2
Date: Sun, 01 Jun 2025 16:52:50 +0000
Message-ID: <411397.c2927527340@nixpkgs.nixlore.dev>
In-Reply-To: <411397@nixpkgs.nixlore.dev>
References: <411397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411397#issuecomment-2927527340
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we backport this, too? I just tried to build #411716, but that fails for darwin when bootstrapping (GHC 9.0.2). So I guess this would be fixed by this?
