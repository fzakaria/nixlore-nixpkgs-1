From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Sun, 10 Nov 2024 17:33:18 +0000
Message-ID: <336801.c2466819396@nixpkgs.nixlore.dev>
In-Reply-To: <336801@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#issuecomment-2466819396
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is about to become much simpler. A build of `darwin.libffi` is coming: #354108 

The rest of the build becomes easier. You can remove the `darwin` import and all of the `BuildInputs` (and the `xcodebuild` reference); these are all provided automatically for Darwin builds now.

I can take a look at the unusual test setup and see if I can fit it into the standard model. The same for replacing the substitutions with patches (it's much clearer to read then).
