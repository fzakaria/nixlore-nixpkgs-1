From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: Multiple python versions collision
Date: Sun, 06 Jul 2025 11:54:36 +0000
Message-ID: <369997.c3041372419@nixpkgs.nixlore.dev>
In-Reply-To: <369997@nixpkgs.nixlore.dev>
References: <369997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369997#issuecomment-3041372419
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is impossible to install both e.g. python3.13 and python3.12 packages at the same time

you can have both if you use priority. And then select which one using the specific version numbers. As was suggested previously.

> I would expect the python3.12 package to install only the python3.12 binary, and not the python3 binary. I am perfectly capable of aliasing python3 plain myself if need be

This very much breaks internal to nixpkgs and is just not something we can do. Because many many packages expect `python3` to be something that exists, e.g. for shebangs. And not runtime, but build time.

There are solutions to your problem. To me this feels like you just never took the time to read or try potential solutions (or understand why what you are asking for is basically impossible).
