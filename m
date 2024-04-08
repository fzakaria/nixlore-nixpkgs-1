From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure in Haskell libraries using -fplugin flag
Date: Mon, 08 Apr 2024 08:58:52 +0000
Message-ID: <302464.c2042222718@nixpkgs.nixlore.dev>
In-Reply-To: <302464@nixpkgs.nixlore.dev>
References: <302464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302464#issuecomment-2042222718
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is https://github.com/haskell/cabal/issues/9375, an issue with cabal that's fixed in 3.10.3.0 (GHC 9.10). I don't know how we work around it. See also https://github.com/commercialhaskell/stack/issues/6251
