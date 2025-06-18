From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: explicitly set commit hash to "Nixpkgs"
Date: Wed, 18 Jun 2025 17:49:26 +0000
Message-ID: <417830.c2985195617@nixpkgs.nixlore.dev>
In-Reply-To: <417830@nixpkgs.nixlore.dev>
References: <417830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417830#issuecomment-2985195617
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice idea, but I think this isn't possible even with a raw archive from github; `curl -fsSL https://github.com/apple/pkl/archive/master.tar.gz | git get-tar-commit-id` returns nothing...

But in my local copy of pkl:

```ShellSession
$ git archive HEAD | git get-tar-commit-id
8bd738ec0b707cf11c8a1b8a816d497a9cd28c7d

$ git rev-parse HEAD
8bd738ec0b707cf11c8a1b8a816d497a9cd28c7d
```
