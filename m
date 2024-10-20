From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.graphite-web
Date: Sun, 20 Oct 2024 02:56:59 +0000
Message-ID: <349435.c2424469810@nixpkgs.nixlore.dev>
In-Reply-To: <349435@nixpkgs.nixlore.dev>
References: <349435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349435#issuecomment-2424469810
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems to have stopped using releases: https://graphite.readthedocs.io/en/stable/install-pip.html
We should package an unstable version of the package.
