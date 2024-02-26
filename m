From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: no dynamic way without enableShared
Date: Mon, 26 Feb 2024 15:36:32 +0000
Message-ID: <288103.c1964439049@nixpkgs.nixlore.dev>
In-Reply-To: <288103@nixpkgs.nixlore.dev>
References: <288103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288103#issuecomment-1964439049
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to make sure: Have you confirmed that this builds the libs with profiling if requested and doesn’t if not?

Yes, I did build the following:
- GHC 9.4.8 true/false
- GHC 9.4.8 false/true
- GHC 9.4.8 false/false
- GHC 8.10.7 false/false

All build the correct variations of libs now.
