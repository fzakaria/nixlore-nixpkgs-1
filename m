From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: accept version & perform runtime checks
Date: Sat, 13 Jul 2024 10:11:18 +0000
Message-ID: <324248.c2226845675@nixpkgs.nixlore.dev>
In-Reply-To: <324248@nixpkgs.nixlore.dev>
References: <324248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324248#issuecomment-2226845675
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in any project limiting Xcode version prevents developers from installing bleeding edge versions of `Xcode` and having their app break.

I'm fine with echoing a warning, I'm fine with providing a way for people to constrain the accepted versions and exiting if the right version isn't available.
I don't see the use of limiting allowable versions by default, that just seems like it introduces bookkeeping that has no business being part of Nixpkgs.
