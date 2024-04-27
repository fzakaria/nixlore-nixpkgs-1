From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.rsbml: fix build
Date: Sat, 27 Apr 2024 06:18:07 +0000
Message-ID: <305638.c2080383390@nixpkgs.nixlore.dev>
In-Reply-To: <305638@nixpkgs.nixlore.dev>
References: <305638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305638#issuecomment-2080383390
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for testing, I saw the same error from ofborg, but the logs don't tell me what's missing on darwin. The xml tests run fine on linux. Any clue?

They say the darwin binaries are  _built with the Apple-supplied version of the [http://www.xmlsoft.org](https://sourceforge.net/projects/sbml/files/libsbml/5.19.0/stable/Mac%20OS%20X/libxml2) parser library,_
see: https://sourceforge.net/projects/sbml/files/libsbml/5.19.0/stable/Mac%20OS%20X/

could this be it?
