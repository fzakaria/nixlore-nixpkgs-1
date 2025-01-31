From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Fri, 31 Jan 2025 18:39:54 +0000
Message-ID: <355847.c2628057746@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2628057746
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval / Process fails with `error: stack overflow; max-call-depth exceeded` for a [treewide](https://github.com/NixOS/nixpkgs/pull/376800) in https://github.com/NixOS/nixpkgs/actions/runs/12976078847/job/36187969238 - haven't seen that before.

Addressed by https://github.com/NixOS/nixpkgs/pull/377434
