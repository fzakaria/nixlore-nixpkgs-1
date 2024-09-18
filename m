From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Wed, 18 Sep 2024 22:29:51 +0000
Message-ID: <330595.c2359553089@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2359553089
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One aspect to consider with a future rewrite is tree sharding: Generating big files like we currently do makes the git repo size grow faster than it has to.
By splitting up the generated code into smaller chunks we can avoid that.

Related issue https://github.com/NixOS/nixpkgs/issues/327064
