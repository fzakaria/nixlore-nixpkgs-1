From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc49, gcc49Stdenv, gfortran49: remove old implementation
Date: Fri, 13 Sep 2024 22:12:18 +0000
Message-ID: <341254.c2350462721@nixpkgs.nixlore.dev>
In-Reply-To: <341254@nixpkgs.nixlore.dev>
References: <341254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341254#issuecomment-2350462721
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that we'll need to bring this back in some way as part of the minimal bootstrap, but even then it only needs to be enough of it for that single use case.

FWIW when this came up previously I believe it was stated by @emilytrau that the minimal bootstrap has no intention of using the main GCC derivations anyway and that it shouldn’t be a blocker to removing old versions from the main tree.
