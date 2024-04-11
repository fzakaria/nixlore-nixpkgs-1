From: "Diamondy4" <Diamondy4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure in Haskell libraries using -fplugin flag
Date: Thu, 11 Apr 2024 10:51:15 +0000
Message-ID: <302464.c2049422503@nixpkgs.nixlore.dev>
In-Reply-To: <302464@nixpkgs.nixlore.dev>
References: <302464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302464#issuecomment-2049422503
X-GitHub-Login: Diamondy4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be applied to GHC 9.6-9.9, only 9.10 got it fixed.
It's also a fix for GHC core library - can it be applied with `configuration-ghc-9.x.x.nix`?
