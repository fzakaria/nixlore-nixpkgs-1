From: "syedmoizurrehman" <syedmoizurrehman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simple-term-menu: 1.6.4 -> 1.6.6
Date: Sun, 05 Jan 2025 17:03:28 +0000
Message-ID: <371182.c2571690113@nixpkgs.nixlore.dev>
In-Reply-To: <371182@nixpkgs.nixlore.dev>
References: <371182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371182#issuecomment-2571690113
X-GitHub-Login: syedmoizurrehman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have replaced `fetchPypi` with `fetchFromGitHub` as former was unable to come up with a correct URL to download the source distribution which resulted in a 404 from Pypi. See more at https://github.com/NixOS/nixpkgs/issues/369009
