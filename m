From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 15:14:34 +0000
Message-ID: <411882.c2919716818@nixpkgs.nixlore.dev>
In-Reply-To: <411882@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#issuecomment-2919716818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found out the package also needs cython to be added, so I did that.

That should be in `build-system`.



> PS: am I supposed to squash my commits before the merge?

Yes. Also make sure to run nixfmt.
