From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/tools: Fix some unstableGitUpdater users
Date: Sun, 05 May 2024 05:17:53 +0000
Message-ID: <308314.c2094636274@nixpkgs.nixlore.dev>
In-Reply-To: <308314@nixpkgs.nixlore.dev>
References: <308314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308314#issuecomment-2094636274
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to implement a better fix if anyone can think of one.

Ended up doing the same thing for another package; I think it makes sense and is far _less_ hacky than `old.meta //` (at least you're explicitly specifying what you want to preserve).
