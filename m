From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: 9.12 -> 9.12-unstable-2025-01-14
Date: Sat, 12 Jul 2025 10:56:48 +0000
Message-ID: <370555.r3012935143@nixpkgs.nixlore.dev>
In-Reply-To: <370555@nixpkgs.nixlore.dev>
References: <370555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370555#pullrequestreview-3012935143
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue about a next release: https://gitlab.com/openconnect/openconnect/-/issues/751

Since the last release is quite outdated, there have been quite a few things fixed, it makes sense to switch to unstable, imho.

Could you rebase on latest unstable?

Also, I think it makes sense to switch to `fetchFromGitLab`
