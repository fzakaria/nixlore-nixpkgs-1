From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fontforge with Python 3.9
Date: Wed, 17 Jul 2024 11:21:32 +0000
Message-ID: <327819.c2233067967@nixpkgs.nixlore.dev>
In-Reply-To: <327819@nixpkgs.nixlore.dev>
References: <327819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327819#issuecomment-2233067967
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that you have the Monoid font installed manually? I can't find any other reference to it in Nixpkgs.

I'll likely have to restrict Fontforge to not build with Python 3.9, which is just going to break that font and similar packages.
