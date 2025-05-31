From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] haskellPackages.selda-sqlite: unbreak
Date: Sat, 31 May 2025 10:12:33 +0000
Message-ID: <412515.c2924860531@nixpkgs.nixlore.dev>
In-Reply-To: <412515@nixpkgs.nixlore.dev>
References: <412515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412515#issuecomment-2924860531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... this seems like a regression. `selda-json` builds fine on release-25.05 right now. I'm confused why, because I assumed it to be broken because `selda-sqlite` is broken. But that's not the case.

Edit: Ah, it's a direct rebuild, not transitive via selda-sqlite. So yeah, this commit currently breaks selda-json.
