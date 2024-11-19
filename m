From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: remove deprecations up until 24.11
Date: Tue, 19 Nov 2024 18:02:29 +0000
Message-ID: <356732.c2486399796@nixpkgs.nixlore.dev>
In-Reply-To: <356732@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732#issuecomment-2486399796
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My suggestion is not to backport to 24.11. It has feature frozen. Considering we won't be making major changes to it, we won't lose anything by not backporting it, after all

I don't have a strong opinion on it. I added the backport label, because clearly the comments indicate that the *intent* was to do this for 24.11.

Since we are still *before* release, I think the removal of deprecated stuff is perfectly fine. I'd agree that after release, we shouldn't do it anymore.

But yeah, if somebody wanted to commit (to) this including the backport, they better do quickly, we only have ~2 days left for that. After that, it will be no backport anyway.
