From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacs-macport hangs during dumping (`temacs`)
Date: Sun, 11 Aug 2024 05:17:50 +0000
Message-ID: <333731.c2282568892@nixpkgs.nixlore.dev>
In-Reply-To: <333731@nixpkgs.nixlore.dev>
References: <333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333731#issuecomment-2282568892
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thanks.

I did find someone else that runs nix with flakes on macOS and they successfully ran the `nix build` command I provided above.  So it must not be terribly hard to get a machine with a correct configuration, I'm just not sure at this point what the two machines I've got have in common.  The fact that this only happens on macport but not the main package is even stranger.
