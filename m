From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.jaxlib: shouldn't force symlinkJoins into RUNPATH
Date: Mon, 01 Jul 2024 23:00:13 +0000
Message-ID: <323619.c2201325542@nixpkgs.nixlore.dev>
In-Reply-To: <323619@nixpkgs.nixlore.dev>
References: <323619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323619#issuecomment-2201325542
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> they are extremely expensive to store, to say nothing of other things.

why are they expensive to store? isn't it just a hierarchy of lightweight symlinks?

in any case, i'm all for cleaning this stuff up
