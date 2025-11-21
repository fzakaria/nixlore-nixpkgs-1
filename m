From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgsStatic.haskellPackages: run checks by default
Date: Fri, 21 Nov 2025 13:02:52 +0000
Message-ID: <342094.c3562939850@nixpkgs.nixlore.dev>
In-Reply-To: <342094@nixpkgs.nixlore.dev>
References: <342094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342094#issuecomment-3562939850
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should do this eventually, but I think it only really makes sense once we have split the tests into separate derivations from the main libraries - otherwise we'd cause too many build failures for stuff that previously built.
