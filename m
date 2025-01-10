From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: fix missing ovsdb binaries
Date: Fri, 10 Jan 2025 14:48:13 +0000
Message-ID: <372478.c2582879528@nixpkgs.nixlore.dev>
In-Reply-To: <372478@nixpkgs.nixlore.dev>
References: <372478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372478#issuecomment-2582879528
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect we don't want to use the nixpkgs `openvswitch` package for binaries unless we're also compiling ovn against that same package/version.

This PR is fine for now. :)

Are you hoping to use this work on stable? Or, since you're really doing the development on this, is unstable ok for your needs for now? Wondering if we need to keep backporting these or if we can target 25.05 for a more useful release with ovn.
