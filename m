From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.8.0 -> 1.0.0
Date: Fri, 16 Aug 2024 13:10:00 +0000
Message-ID: <333897.c2293482725@nixpkgs.nixlore.dev>
In-Reply-To: <333897@nixpkgs.nixlore.dev>
References: <333897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333897#issuecomment-2293482725
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was it supposed to fix https://github.com/NixOS/nixpkgs/issues/332957?

From what I see, it used to fail with
```
error[E0282]: type annotations needed for `Box<_>`
```
since 30889c3463e6 (cargo,clippy,rustc,rustfmt: 1.79.0 -> 1.80.0),
then this PR's (cff74769bf09 harmonia: 0.8.0 -> 1.0.0) fixed it,
but now it fails again on e402d09f39acf9b5e7ee2ba20cf15c79e04e25fa (current master)
with the very same error.

I tried to bisect it and got lost in a maze of merge commits, sorry.
