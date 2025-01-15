From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OCaml: disable a few broken packages
Date: Wed, 15 Jan 2025 13:28:52 +0000
Message-ID: <317361.c2592860813@nixpkgs.nixlore.dev>
In-Reply-To: <317361@nixpkgs.nixlore.dev>
References: <317361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317361#issuecomment-2592860813
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken packages can be overridden to make them work but a throw is fatal. If a package is not going to be fixed though, why not just remove it completely?

In the case of stdcompat it does have 5.2 support in an unreleased commit. https://github.com/thierry-martinez/stdcompat/commit/13aef7a2221d32493fc141e68ed6ba4a35288699
