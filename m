From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose stage0 vmr derivations
Date: Sat, 07 Sep 2024 02:05:50 +0000
Message-ID: <326815.c2335000936@nixpkgs.nixlore.dev>
In-Reply-To: <326815@nixpkgs.nixlore.dev>
References: <326815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326815#issuecomment-2335000936
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Since it takes so long to build, it's nice to be able to check things on stage0 first.  In the past I've just hacked the source to point to stage0, but this makes it a bit easier.

Wouldn't it be better to add stuff to `checkPhase` then instead?
That way if stage0 failed it wouldn't continue building the rest
