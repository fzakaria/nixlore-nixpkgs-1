From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: 16.4 -> 17.0
Date: Tue, 08 Oct 2024 16:04:28 +0000
Message-ID: <345260.c2400251016@nixpkgs.nixlore.dev>
In-Reply-To: <345260@nixpkgs.nixlore.dev>
References: <345260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345260#issuecomment-2400251016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't nearly complete a run of it, though, without crashing my machine.

That is not expected.

> I would love to have a way to only test direct reverse dependencies of `postgresql` - but I don't know how.

We could do a hydra jobset but how do you assess the situation outside of postgres extensions: Are there expected to be many breakages?
