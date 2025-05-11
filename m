From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc912.{feed,xml-conduit}: fix
Date: Sun, 11 May 2025 10:14:42 +0000
Message-ID: <406003.c2869670466@nixpkgs.nixlore.dev>
In-Reply-To: <406003@nixpkgs.nixlore.dev>
References: <406003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406003#issuecomment-2869670466
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no. I was more curious about why you are fixing a 9.12 build. I also noticed that xml-conduit is broken because I am playing with reflex-dom on 9.12 and the lack of any hydra jobs to actually determine if they are working is slightly annoying.
