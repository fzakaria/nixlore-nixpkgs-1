From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support embedding recipe of MELPA packages when generating the index (`recipes-archive-melpa.json`)
Date: Wed, 28 Aug 2024 12:13:28 +0000
Message-ID: <334888.c2315158935@nixpkgs.nixlore.dev>
In-Reply-To: <334888@nixpkgs.nixlore.dev>
References: <334888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334888#issuecomment-2315158935
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be a good idea to create a `pkgs.formats.melpa-recipe` generator?

What is the motivation?

When this issue is resolved, for generated packages, recipe content strings are used.  For manual packages, probably only setting `:files` is enough.

In addition, one goal of this issue is to avoid using a derivation for recipe.  However, the protocol of `pkgs.formats` must use a derivation.
