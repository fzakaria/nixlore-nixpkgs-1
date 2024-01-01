From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Mon, 01 Jan 2024 22:02:24 +0000
Message-ID: <278142.c1873497404@nixpkgs.nixlore.dev>
In-Reply-To: <278142@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#issuecomment-1873497404
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These comments are in line with the [python packaging documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function-buildpythonpackage-function), so they are fine and should stay.

This is an example code, indeed a typical tutorial, with a clear intention of teaching.
Such comments in tutorial code are not meant to be replicated on production code.
Comments in production code have another different purpose, namely to provide useful info about the code that is not obvious by a mere reading.
An example is the one right before `disabledTestPaths`.

On the other hand, your next suggestion of using `with python3Packages` will obviate this.
