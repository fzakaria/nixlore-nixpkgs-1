From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Sun, 12 Jan 2025 16:13:06 +0000
Message-ID: <371242.c2585794148@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2585794148
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think it would be the end of the world to just mark it as broken

Well, if it was only x86_64-darwin, yeah. But since it also appeared on aarch64-darwin at least once (see https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2575981470), I don't think this would be enough.

> Have you tried reproducing the failure on the community builder? `git bisect start --first-parent` is usually a good first step for these kinds of situations.

That will be my next step, but I have too many builds running right now to even think about it :D
