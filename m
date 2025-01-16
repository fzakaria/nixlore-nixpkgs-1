From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure in Haskell libraries using -fplugin flag
Date: Thu, 16 Jan 2025 15:36:53 +0000
Message-ID: <302464.c2596051695@nixpkgs.nixlore.dev>
In-Reply-To: <302464@nixpkgs.nixlore.dev>
References: <302464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302464#issuecomment-2596051695
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#371032 will resolve this, I think, since 9.8.4 becomes the default. 9.6.6 would remain affected, but I'm not really sure it would be worth it to patch it (I assume you could use Cabal 3.14 for building manually if necessary?!).
