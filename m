From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fontforge with Python 3.9
Date: Wed, 17 Jul 2024 10:16:35 +0000
Message-ID: <327819.c2232951775@nixpkgs.nixlore.dev>
In-Reply-To: <327819@nixpkgs.nixlore.dev>
References: <327819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327819#issuecomment-2232951775
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for the report. Adding the specific commits helped a lot.

I'm able to reproduce by building the `python39Packages.fontforge` attribute, which is required by the Monoid font. Every other configuration of fontforge seems to be unaffected.

Monoid seems to be unable to build with a more recent Python version, pinging the maintainer: @romildo
