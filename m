From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] emacs28-macport: incorporate security patches
Date: Wed, 27 Mar 2024 11:58:51 +0000
Message-ID: <299470.c2022595880@nixpkgs.nixlore.dev>
In-Reply-To: <299470@nixpkgs.nixlore.dev>
References: <299470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299470#issuecomment-2022595880
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! I'm sorry.  This PR targets `release-23.11` and needs that commit[1], however that commit is backported to `staging-23.11`.

Any ideas how to deal with this?  Since this PR fixes some CVEs, it would be good to deliver it ASAP.

[1]: https://github.com/NixOS/nixpkgs/commit/a22eb1a5f88039c04584f5cbd3ec10584a524ec0
