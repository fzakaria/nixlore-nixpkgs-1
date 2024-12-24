From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: BlackBeard
Date: Tue, 24 Dec 2024 18:06:28 +0000
Message-ID: <367885.c2561328036@nixpkgs.nixlore.dev>
In-Reply-To: <367885@nixpkgs.nixlore.dev>
References: <367885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367885#issuecomment-2561328036
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested both build, and indeed failed to make it work in both cases, with any provider.  I have opened an issue at blackbeard ([matheusfillipe/blackbeard#1](https://github.com/matheusfillipe/blackbeard/issues/1)), I think upstream needs to fix the API.

I'm not sure what the policy is in this case, should the packaged be included in nixpkgs anyways; or the PR are just left open, waiting for upstream fix; or should we just close everything until upstream produces a working software?
