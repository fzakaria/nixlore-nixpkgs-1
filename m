From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Mon, 09 Jun 2025 13:41:42 +0000
Message-ID: <407920.r2910106620@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#pullrequestreview-2910106620
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

One optional suggestion.

I guess I'll rebuild the extensions with it now and see if I catch something obvious. But if that's not the case, I'd say that we should ship it: I'm very much in favor of getting rid fo the `pathsToLink`-hack asap, but I do agree that this is a valid correctness fix.

That being said, if a bit more testing was successful, I'd prefer to merge it rather quick because that's still the kind of change I'd like to see on unstable for a while instead of pushing this right before 25.11.

EDIT: right, this doesn't even rebuild most extensions.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
