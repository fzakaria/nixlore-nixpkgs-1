From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate packages away from "python setup.py test"
Date: Fri, 21 Aug 2026 00:41:01 +0000
Message-ID: <331159.c5363785505@nixpkgs.nixlore.dev>
In-Reply-To: <331159@nixpkgs.nixlore.dev>
References: <331159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331159#issuecomment-5363785505
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only `calibre` left, and `python3Packages.pdfquery` which has a comment about it having no tests because `python setup.py test` is deprecated.
