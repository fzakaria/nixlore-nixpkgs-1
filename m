From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gz-utils: correct dependencies, run tests, build docs
Date: Mon, 28 Apr 2025 08:05:08 +0000
Message-ID: <401787.c2834322828@nixpkgs.nixlore.dev>
In-Reply-To: <401787@nixpkgs.nixlore.dev>
References: <401787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401787#issuecomment-2834322828
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Guelakais
The convention is not 1 commit per file, it is 1 commit per task.
And in this PR, each commit does indeed accomplish a different task, as they each fix a different issue or add a new feature to the package.

Squashing onto the original commit is not a thing in nixpkgs, as that would alter history.
