From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pipBuildHook: check PEP517 build dependencies
Date: Sun, 26 Nov 2023 13:34:37 +0000
Message-ID: <270139.c1826786211@nixpkgs.nixlore.dev>
In-Reply-To: <270139@nixpkgs.nixlore.dev>
References: <270139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270139#issuecomment-1826786211
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that applying this change to `poetry2nix` surfaced a bunch of issues with the existing tests: https://github.com/nix-community/poetry2nix/pull/1431

~Given that nixpkgs contains many more packages I expect this change to break quite a few packages.~ Turns out this hook is only used for python2, so it could probably go directly to master.
