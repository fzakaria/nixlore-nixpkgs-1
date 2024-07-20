From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pykeepass: fix No module found pkg_resources
Date: Sat, 20 Jul 2024 20:08:54 +0000
Message-ID: <328675.c2241281262@nixpkgs.nixlore.dev>
In-Reply-To: <328675@nixpkgs.nixlore.dev>
References: <328675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328675#issuecomment-2241281262
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is due to Python 3.12 no longer including this module by default.

No, it's actually because I erroneously removed setuptools from the dependencies in 805943e5fa5e0985ad01cc691327a4382a7f3d99.
