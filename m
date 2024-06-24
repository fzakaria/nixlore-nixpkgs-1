From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.eigenpy: 3.6.0 -> 3.7.0, build with buildPythonPackage
Date: Mon, 24 Jun 2024 09:35:15 +0000
Message-ID: <320945.c2186048833@nixpkgs.nixlore.dev>
In-Reply-To: <320945@nixpkgs.nixlore.dev>
References: <320945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320945#issuecomment-2186048833
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that one test failure in pinocchio is not related to this PR, because it is also failing on hydra now: https://hydra.nixos.org/build/262799580/nixlog/1/tail
