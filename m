From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deform: remove nose dependency
Date: Mon, 22 Jul 2024 08:57:45 +0000
Message-ID: <328917.c2242440430@nixpkgs.nixlore.dev>
In-Reply-To: <328917@nixpkgs.nixlore.dev>
References: <328917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328917#issuecomment-2242440430
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URL in the comment beside the `license` is a 404. Going by [their `LICENSE.txt`](https://github.com/Pylons/deform/blob/fdc43d59de7d11b0e3ba1b92835b780cfe181719/LICENSE.txt), we can see that the correct expression is `license = [ lib.licenses.bsd3 lib.licenses.cc-by-30 ]`. Could you correct that (and remove the `with lib` while you’re at it)?

There’s also some optional testing dependencies listed in [`setup.py`](https://github.com/Pylons/deform/blob/fdc43d59de7d11b0e3ba1b92835b780cfe181719/setup.py) that might be worth including, although perhaps a Selenium dependency would be a bit much.
