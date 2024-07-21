From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Sun, 21 Jul 2024 14:41:43 +0000
Message-ID: <328922.c2241634164@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#issuecomment-2241634164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please yank the package entirely, or we'll get new consumers eventually.

> pytest-runner depends on deprecated features of setuptools and relies on features that break security mechanisms in pip.

https://pypi.org/project/pytest-runner/
https://github.com/pytest-dev/pytest-runner/
