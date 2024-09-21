From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kabeljau (on Darwin)
Date: Sat, 21 Sep 2024 20:54:44 +0000
Message-ID: <343346.c2365316837@nixpkgs.nixlore.dev>
In-Reply-To: <343346@nixpkgs.nixlore.dev>
References: <343346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343346#issuecomment-2365316837
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this really an Inkscape problem and not a this directory can't be created on darwin problem?

It's "inkscape breaks when run in the sandbox".

I wonder if a tempdir would solve it.
