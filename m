From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/pkgs: remove `with lib;`, part 2
Date: Sat, 17 Aug 2024 13:41:15 +0000
Message-ID: <335232.r2244102066@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232#pullrequestreview-2244102066
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I feel satisfied with the explanation for the rebuilds and like the change. The merge conflicts are probably going to be annoying. I suspect that some will prefer `let inherit (lib) …;` to the changes here, but it seems okay for those people to bikeshed that in their own packages later.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
