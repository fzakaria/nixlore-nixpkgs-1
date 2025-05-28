From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-documentserver: cannot print or create PDF
Date: Wed, 28 May 2025 20:01:13 +0000
Message-ID: <385236.c2917468877@nixpkgs.nixlore.dev>
In-Reply-To: <385236@nixpkgs.nixlore.dev>
References: <385236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385236#issuecomment-2917468877
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am hitting two issues right now, one being this one. Because when converting to pdf I get this error `nodeJS - error spawnAsync Error: /nix/store/vnvzn9k8qkgndg3wh0vfixdyk37pd6a0-x2t-8.3.2/bin/x2t /tmp/ASC_CONVERT2025428-17xeu8j.cds7/params.xml exited with signal: SIGSEGV` which lead me to believe it's this issue. The font error does not cause x2t to crash. Maybe they have a related origin, such as misconfigured fonts.
