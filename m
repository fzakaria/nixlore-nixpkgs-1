From: "jamietanna" <jamietanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lakectl
Date: Wed, 21 Feb 2024 10:34:22 +0000
Message-ID: <289408.c1956355114@nixpkgs.nixlore.dev>
In-Reply-To: <289408@nixpkgs.nixlore.dev>
References: <289408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289408#issuecomment-1956355114
X-GitHub-Login: jamietanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not done much Nix stuff, but I'm a maintainer on oapi-codegen.

Maybe try `go mod download` then `go generate ...`? But looking at the project's `Makefile` there's a few other things that may need to be made alongside it :thinking: 

It looks like the project has the version of `oapi-codegen` pinned correctly, so it _should_ work :thinking:
