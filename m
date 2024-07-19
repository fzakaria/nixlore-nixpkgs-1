From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Fri, 19 Jul 2024 13:08:02 +0000
Message-ID: <328415.c2239096574@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2239096574
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you worried about it breaking due to incompatible versions? I doubt that would happen as the distutils code probably doesn't change.

I dunno, there’s a whole bunch of commits in the repository you were using that postdate 3.12’s release.

Fair point about the indirect dependencies thing.
