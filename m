From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 07 Apr 2025 12:53:53 +0000
Message-ID: <384708.c2783241273@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2783241273
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PyQt5 is taking an awfully long time to build—I started around 11 PM last night, and it's still going. I first tried building pydantic-core and gave up after 4 hours, but PyQt5 is taking even longer 😅 [@raboof](https://github.com/raboof), is this normal?

Ouch, that does not sound right. Some derivations can be quite heavy, but this sounds excessive. This is building `python3Packages.pyqt5`, right?

At the beginning of the build, does it say it'll just build this one derivation, or does it announce it'll be rebuilding many derivations?

Are you almost out of memory?
