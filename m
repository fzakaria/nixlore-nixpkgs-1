From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker build does not work
Date: Fri, 07 Jun 2024 01:24:21 +0000
Message-ID: <317765.c2153689715@nixpkgs.nixlore.dev>
In-Reply-To: <317765@nixpkgs.nixlore.dev>
References: <317765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317765#issuecomment-2153689715
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, I see `docker build` does `docker buildx build` on NixOS 24.05 (aarch64-linux).
```
$ docker build
ERROR: "docker buildx build" requires exactly 1 argument.
See 'docker buildx build --help'.

Usage:  docker buildx build [OPTIONS] PATH | URL | -

Start a build
```
