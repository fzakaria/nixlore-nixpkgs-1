From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicost: init at 1.1.18
Date: Sun, 08 Mar 2026 16:05:20 +0000
Message-ID: <301782.c4019364093@nixpkgs.nixlore.dev>
In-Reply-To: <301782@nixpkgs.nixlore.dev>
References: <301782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301782#issuecomment-4019364093
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, you are suggesting that the application should be moved to python folder.

Hold on a minute. If this package is built with `buildPythonApplication`, it must end up as a Python module in `pkgs/development/python-modules/packageName/`, and then the main programme, if there is one, must be called from `pkgs/by-name/ki/kicost`. If the creator of the pr didn't do that, the whole thing doesn't comply with the guidelines twice over. It should never have been approved even once.

I can even give you an example where this had to be done exactly like that, precisely because I had to do it exactly like that.: https://github.com/NixOS/nixpkgs/pull/396754

I've already gone through all this before. This PR does not comply with the guidelines and will not be merged as it stands. As long as the PR remains closed, the discussion is obsolete. Even if it is reopened, my proposed changes must be incorporated.
