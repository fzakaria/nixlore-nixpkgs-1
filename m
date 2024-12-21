From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sioyek on darwin (issue in QT dependencies?)
Date: Sat, 21 Dec 2024 20:46:21 +0000
Message-ID: <366069.c2558236716@nixpkgs.nixlore.dev>
In-Reply-To: <366069@nixpkgs.nixlore.dev>
References: <366069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366069#issuecomment-2558236716
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated this and found what's causing the problematic `-l` argument in `/nix/store/5sb3jk5jagkx0lhj0szi1xj19scmgcbr-qtspeech-6.8.0/lib/QtTextToSpeech.framework/Resources/QtTextToSpeech.prl`. See my ~~draft~~ PR #367206 for details and a potential fix.
