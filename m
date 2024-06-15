From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Sat, 15 Jun 2024 00:39:09 +0000
Message-ID: <319591.c2168993693@nixpkgs.nixlore.dev>
In-Reply-To: <319591@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#issuecomment-2168993693
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up - it's not a big deal creating a bunch of commits while you're working on the PR, but in the end, the work will have to be squashed down into ["logical units"](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). While nothing else is specified, it's very usual for the initialization of a single package to be regarded as a single logical unit. Something like this:

```
maintainers: add repomaa
ksoloti: init at 1.0.12-8
```
