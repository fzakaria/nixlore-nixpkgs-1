From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nixpkgs meta] Add linting for common anti-patterns in CI
Date: Sat, 24 May 2025 11:13:04 +0000
Message-ID: <410468.c2906777104@nixpkgs.nixlore.dev>
In-Reply-To: <410468@nixpkgs.nixlore.dev>
References: <410468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410468#issuecomment-2906777104
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a pr for adding *missing `meta.maintainers`* (at least on python packages as a first step). I was requested for a stronger justification for including empty maintainer fields:
- https://github.com/NixOS/nixpkgs/pull/334527
