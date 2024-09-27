From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] floorp: 11.17.5 -> 11.18.1
Date: Fri, 27 Sep 2024 10:28:48 +0000
Message-ID: <344739.c2378961622@nixpkgs.nixlore.dev>
In-Reply-To: <344739@nixpkgs.nixlore.dev>
References: <344739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344739#issuecomment-2378961622
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cherry-pick CI workflow fails, but IMO can be ignored in this case. It fails (or rather, spits out a warning as it says itself in the log) since the cherry-picked commits do not match 1:1 due to indentation differences. 

These are simply a result from the `nixfmt`ing which has been done on `master`, but I'd rather not backport formatting commits.
