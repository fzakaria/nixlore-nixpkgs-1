From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pyscard: fix build
Date: Sat, 02 Nov 2024 04:21:12 +0000
Message-ID: <352828.c2452853399@nixpkgs.nixlore.dev>
In-Reply-To: <352828@nixpkgs.nixlore.dev>
References: <352828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352828#issuecomment-2452853399
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding it to the nix build-inputs did not work so I made a replace which fixed it.

Because you've not packaged https://pypi.org/project/swig/ ? Swig doesn't have python binding itself.

This is not a fix.
