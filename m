From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashable-1.4.5.0 will break build purity of Haskell packages
Date: Fri, 27 Dec 2024 16:15:33 +0000
Message-ID: <318321.c2563841861@nixpkgs.nixlore.dev>
In-Reply-To: <318321@nixpkgs.nixlore.dev>
References: <318321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318321#issuecomment-2563841861
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be closed? Both LTS and Nightly use versions that are not affected by this: https://www.stackage.org/lts-23.1/package/hashable-1.4.7.0

Since they both use versions >=1.4.7.0, which is the one that disables arch-native by default: https://hackage.haskell.org/package/hashable-1.5.0.0/changelog
