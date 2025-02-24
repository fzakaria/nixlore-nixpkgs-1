From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 24 Feb 2025 07:26:35 +0000
Message-ID: <383165.c2677613947@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#issuecomment-2677613947
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to adjust the `isCross` condition for some cases like `ghcEnv` further down as well:

https://github.com/NixOS/nixpkgs/pull/383165/files#diff-ecbb52cabde8d2b534840aec8171e96ab1df53c6c676570de3a881621daa25ceL786-L798
