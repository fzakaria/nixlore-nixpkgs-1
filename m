From: "Diamondy4" <Diamondy4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure in Haskell libraries using -fplugin flag
Date: Mon, 08 Apr 2024 13:15:07 +0000
Message-ID: <302464.c2042731898@nixpkgs.nixlore.dev>
In-Reply-To: <302464@nixpkgs.nixlore.dev>
References: <302464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302464#issuecomment-2042731898
X-GitHub-Login: Diamondy4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier There is this haskell/cabal#9384 PR that should fix it. haskell.nix seem to use it too input-output-hk/haskell.nix#2101
