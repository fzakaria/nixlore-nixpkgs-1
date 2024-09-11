From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure in Haskell libraries using -fplugin flag
Date: Wed, 11 Sep 2024 18:16:15 +0000
Message-ID: <302464.c2344367756@nixpkgs.nixlore.dev>
In-Reply-To: <302464@nixpkgs.nixlore.dev>
References: <302464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302464#issuecomment-2344367756
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Diamondy4 such patches would need to be applied to the respective GHC derivation. Core libs are bundled with GHC.
