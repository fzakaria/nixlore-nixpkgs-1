From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ani-skip: init at 1.0.1
Date: Thu, 05 Sep 2024 14:14:13 +0000
Message-ID: <339027.c2331797283@nixpkgs.nixlore.dev>
In-Reply-To: <339027@nixpkgs.nixlore.dev>
References: <339027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339027#issuecomment-2331797283
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 any chance we could make progress on this (the remaining CI action seems to be stuck, and there are no tests anyway)?

If you're not convinced by my message above, imagine the following scenario (which has happened to me multiple times with other packages): a user wants a new commit from upstream, but they haven't done a release with it, and the nixpkgs package follows its release cycle, so they have to override the src themself. If there were dependencies introduced since the last release, they would have to add those too, and if the dependencies are hardcoded, instead of being an attribute, the user would have to override the postPatch phase (copying and modifying the original), which, in my opinion, is bad.
