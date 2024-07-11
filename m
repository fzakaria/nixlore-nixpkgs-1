From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.binwalk: support Python 3.12
Date: Thu, 11 Jul 2024 12:05:39 +0000
Message-ID: <325865.c2222757469@nixpkgs.nixlore.dev>
In-Reply-To: <325865@nixpkgs.nixlore.dev>
References: <325865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325865#issuecomment-2222757469
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since upstream binwalk is unmaintained, I think we should consider moving to a fork instead; there's already one used by Gentoo and Alpine Linux. I made a PR for it: #326295.
