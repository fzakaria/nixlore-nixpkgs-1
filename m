From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Wed, 04 Dec 2024 13:48:18 +0000
Message-ID: <361114.c2517454683@nixpkgs.nixlore.dev>
In-Reply-To: <361114@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#issuecomment-2517454683
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made it more akin to a wrapProgram-style hook (it actually has the same API as `makeWrapper`/`wrapProgram` now, with some added flags). I still have to write some tests and revise the docs but honestly I'm kind of burnt out from working on this one PR (and its dependents) for 3 days straight and I'll come back to this a bit later
