From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.caldav: remove outdated substitutes, test with xandikos
Date: Sat, 16 Dec 2023 03:55:52 +0000
Message-ID: <274603.c1858704935@nixpkgs.nixlore.dev>
In-Reply-To: <274603@nixpkgs.nixlore.dev>
References: <274603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274603#issuecomment-1858704935
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also of interest might be https://github.com/NixOS/nixpkgs/pull/243229#pullrequestreview-1528358013 which I also caught while looking at the `setup.py`, it should be safe to move them to just `nativeCheckInputs` but upstream hasn't done so yet
