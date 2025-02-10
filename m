From: "ollyfg" <ollyfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-modules.appengine-python-standard: init
Date: Mon, 10 Feb 2025 06:21:44 +0000
Message-ID: <380457.c2647020502@nixpkgs.nixlore.dev>
In-Reply-To: <380457@nixpkgs.nixlore.dev>
References: <380457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380457#issuecomment-2647020502
X-GitHub-Login: ollyfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you both very much for your help so far - it's been really useful!

Would one of you be able to help me with a problem I'm hitting when building this locally (`nix-build -A python312Packages.appengine-python-standard`).

This package depends on `urllib3`. It requires a version between `1.26.2` and `2`.
Unfortunately the current version of urllib3 (both in pypi and so the one packaged in nix) is `2.3.0`.

I know how to make a new version of `urllib3` pinned to the oldest `1.x` version, but I imagine there are conventions around where/how to do this:

 -  Do I put it in the urlllib3 package as some other kind of export?
 -  Do I build it inside my package (so put a second `buildPythonPackage` call in my package)?

Would you mind pointing me in the right direction? ideally another package with a similar issue, so I can see how it's supposed to be done.
