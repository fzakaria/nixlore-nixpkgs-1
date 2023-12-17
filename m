From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: re-enable some tests and fix update script path
Date: Sun, 17 Dec 2023 01:30:38 +0000
Message-ID: <274461.c1859007248@nixpkgs.nixlore.dev>
In-Reply-To: <274461@nixpkgs.nixlore.dev>
References: <274461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274461#issuecomment-1859007248
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh... that test failor is a bit hard to read, since there are at least two logs interleaved... :upside_down_face: I think the broken test is unrelated to what I enabled, since https://gist.github.com/GrahamcOfBorg/7ecf71aa4d8e235d39122a6c39f96bca#file-ofborg-eval-lib-tests-L5053-L5055 seems to indicate the passing of the git-tests and https://gist.github.com/GrahamcOfBorg/7ecf71aa4d8e235d39122a6c39f96bca#file-ofborg-eval-lib-tests-L5604 says something about "hashDerivationModulo appears broken" in some kind of nix-related stuff. I can't see how these two patches would have anything to do with this and so I will just rebase onto the last staging commit and hope for the best :upside_down_face:
