From: "lavafroth" <lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deform: remove nose dependency
Date: Mon, 22 Jul 2024 12:00:10 +0000
Message-ID: <328917.c2242783775@nixpkgs.nixlore.dev>
In-Reply-To: <328917@nixpkgs.nixlore.dev>
References: <328917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328917#issuecomment-2242783775
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've corrected the licenses and removed the `with lib` in the `meta` attribute. About the extra dependencies, the functional tests are run using the [`run-selenium-tests.bash`](https://github.com/Pylons/deform/blob/fdc43d59de7d11b0e3ba1b92835b780cfe181719/run-selenium-tests.bash) file which spins up a server. Let me know if we'd want to include those tests and dependencies as well.
