From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Fri, 19 Apr 2024 15:13:38 +0000
Message-ID: <305068.c2066784563@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#issuecomment-2066784563
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, hopefully last thing from me: You should add this to the tested set of the haskell-updates branch now, because otherwise we won’t notice when we break it. (I thought of this when you opened the PR, but while it was in non-hackage-packages the CI would have picked it up automatically.)

The list is here: https://github.com/NixOS/nixpkgs/blob/50e70209312d189d0bf992efb0b271367d9dd7d1/pkgs/top-level/release-haskell.nix#L265
