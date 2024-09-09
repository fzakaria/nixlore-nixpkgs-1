From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: use numpy.coreIncludeDir
Date: Mon, 09 Sep 2024 20:30:22 +0000
Message-ID: <340832.c2339029747@nixpkgs.nixlore.dev>
In-Reply-To: <340832@nixpkgs.nixlore.dev>
References: <340832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340832#issuecomment-2339029747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That `substituteInPlace` can be applied unconditionally, which is better anyway because it makes sure it still applies when matplotlib is updated.

OK that makes sense. In #338334 it was useful to apply that substitution conditionally, in order to catch multiple conflicting numpys in the PYTHONPATH before building, but that is now less relevant.
