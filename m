From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc967: init at 9.6.7
Date: Sun, 30 Mar 2025 18:06:06 +0000
Message-ID: <394686.c2764678957@nixpkgs.nixlore.dev>
In-Reply-To: <394686@nixpkgs.nixlore.dev>
References: <394686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394686#issuecomment-2764678957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, hadrian is failing with:
```
       > Configuring hadrian-0.1.0.0...
       >
       > Setup: Encountered missing or private dependencies:
       > directory >=1.3.9.0 && <1.4
```
I assume, that 9.6.7 can't be bootstrapped with 9.2.4 (?). Will investigate later.
