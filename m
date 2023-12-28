From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pydantic_2
Date: Thu, 28 Dec 2023 12:42:43 +0000
Message-ID: <263228.c1871131692@nixpkgs.nixlore.dev>
In-Reply-To: <263228@nixpkgs.nixlore.dev>
References: <263228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263228#issuecomment-1871131692
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> dream2nix

will fail for complex project. did not checked - but pretty sure - cool, ambitious - but cannot handle edge cases - which is blocker

> poetry2nix

I use it, but need to do for each project, neither can shell directly into, until do it.

> pyprojectx

not nix and not sure why it is better than pure poetry.

i seek for `nix develop/build/run` + `poetry` usage directly, not via some yet another tool to install, just some automated glue for nix+poetry.
