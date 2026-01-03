From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] glibc: 2.40-66 -> 2.42-47
Date: Sat, 03 Jan 2026 21:48:11 +0000
Message-ID: <379542.c3707389778@nixpkgs.nixlore.dev>
In-Reply-To: <379542@nixpkgs.nixlore.dev>
References: <379542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379542#issuecomment-3707389778
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages removed in here are an intersection of

* either dead or shouldn't be in nixpkgs for other reasons (see the commit messages for the hyper* stuff I removed, that should've _never_ been merged in the first place!)
* breaks with the new glibc

Everything else is either fixed or marked as broken (or missed while checking Hydra).
