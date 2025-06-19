From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceVarsWith: Have a way to ignore failed replacements
Date: Thu, 19 Jun 2025 19:28:51 +0000
Message-ID: <414865.c2988977721@nixpkgs.nixlore.dev>
In-Reply-To: <414865@nixpkgs.nixlore.dev>
References: <414865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414865#issuecomment-2988977721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is repetitive and maybe initially a bit time consuming to switch over. I know, because I switched all of Nixpkgs over.

The point is, that it will save you time and effort down the road, when suddenly things *don't* work as expected anymore, because some of the files changed. Those error messages are worth gold in that case, because you know exactly what to look for and where. That's why those changes were made - ultimately there are saving much more than they cost.
