From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flake: fix `nix flake check --all-systems --no-build` again (again)
Date: Wed, 02 Apr 2025 19:46:57 +0000
Message-ID: <395558.c2773567710@nixpkgs.nixlore.dev>
In-Reply-To: <395558@nixpkgs.nixlore.dev>
References: <395558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395558#issuecomment-2773567710
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this should work for real this time :) Sorry for the noise.

Of note is that I missed a few other eval failures. Those are now fixed in 837ff226bbd44c29303611703a4085d48f0957c9.
