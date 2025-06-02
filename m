From: "remyvv" <remyvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddev: match upstream usage of git tag in ldflags version constants
Date: Mon, 02 Jun 2025 08:48:52 +0000
Message-ID: <344503.c2929495568@nixpkgs.nixlore.dev>
In-Reply-To: <344503@nixpkgs.nixlore.dev>
References: <344503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344503#issuecomment-2929495568
X-GitHub-Login: remyvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@montchr Can you update the PR to also add the new version format to the `passthru.test.version` as well? Thanks!

For example:
```
...
  passthru.tests.version = testers.testVersion {
    package = ddev;
    version = "v${version}";
...
```
