From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] python310Packages.hg-git: 1.0.2 -> 1.0.3
Date: Sun, 18 Feb 2024 19:42:26 +0000
Message-ID: <289826.c1951426041@nixpkgs.nixlore.dev>
In-Reply-To: <289826@nixpkgs.nixlore.dev>
References: <289826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289826#issuecomment-1951426041
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current version on 23.11 is not compatible with mercurial 6, only mercurial 5, which is not available. We need to upgrade to 1.1.0 to make it work.
