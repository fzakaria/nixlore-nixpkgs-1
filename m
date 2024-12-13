From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.stdlib: init at master (future 9.0)
Date: Fri, 13 Dec 2024 12:20:15 +0000
Message-ID: <364617.c2541328303@nixpkgs.nixlore.dev>
In-Reply-To: <364617@nixpkgs.nixlore.dev>
References: <364617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364617#issuecomment-2541328303
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The brand new `stdlib` packages fails to build with coq master:

~~~
Error: The package coq-stdlib does not have any user defined stanzas attached
to it. If this is intentional, add (allow_empty) to the package definition in
the dune-project file
-> required by _build/default/coq-stdlib.install
-> required by alias install
~~~
