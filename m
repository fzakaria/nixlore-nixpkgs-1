From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Mon, 23 Sep 2024 11:02:33 +0000
Message-ID: <328922.c2367887036@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#issuecomment-2367887036
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was deprecated upstream 5y ago. Consumers need to move on.

> pytest-runner depends on deprecated features of setuptools and relies on features that break security mechanisms in pip. For example ‘setup_requires’ and ‘tests_require’ bypass pip --require-hashes. See also [pypa/setuptools#1684](https://github.com/pypa/setuptools/issues/1684).

https://github.com/pytest-dev/pytest-runner/#deprecation-notice
