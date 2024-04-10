From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] linuxPackages.v4l2loopback: unstable-2023-11-23 -> 0.12.7-unstable-2024-02-12
Date: Wed, 10 Apr 2024 08:35:45 +0000
Message-ID: <299868.r1991107623@nixpkgs.nixlore.dev>
In-Reply-To: <299868@nixpkgs.nixlore.dev>
References: <299868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299868#pullrequestreview-1991107623
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like the `linuxPackages_testing_bcachefs` failure is irrelevant as it's for v6.5 (currently EOL / removed).

After rebasing, the rest (excluding 6.5) still build.

Reviewed-by: eclairevoyant <eclairevoyant@users.noreply.github.com>
