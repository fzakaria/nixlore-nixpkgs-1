From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: `modules.sh` should check JSON output for predictability (23.05 backport)
Date: Tue, 19 Dec 2023 17:34:39 +0000
Message-ID: <275268.c1863209475@nixpkgs.nixlore.dev>
In-Reply-To: <275268@nixpkgs.nixlore.dev>
References: <275268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275268#issuecomment-1863209475
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs to be updated with the changes from the main PR. And this should also be backported to 23.11 if we backport to 23.05.

Note that in most cases you can automatically get a bot to do backports for you by adding the `backport <branch>` label to PRs on master.
