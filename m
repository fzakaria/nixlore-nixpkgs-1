From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak cabal-plan-bounds on 9.6, add myself as maintainer
Date: Sun, 22 Oct 2023 14:20:31 +0000
Message-ID: <261261.c1774108019@nixpkgs.nixlore.dev>
In-Reply-To: <261261@nixpkgs.nixlore.dev>
References: <261261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261261#issuecomment-1774108019
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata, note that, I think, currently there is no hydra job for these packages on ghc 9.6. So we will not automatically notice and inform you if they break.
