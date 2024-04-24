From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Wed, 24 Apr 2024 03:04:07 +0000
Message-ID: <306341.c2073922593@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2073922593
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose the following, if multiple version support is wanted: Have a `forgejo_<major version>`, i.e `forgejo_7`attribute for each LTS, and then just `forgejo` for the latest release(LTS or not).

Going by [the release schedule](https://forgejo.org/docs/v7.0/developer/release/#release-cycle), there will be a 3-month overlap every year where there are multiple supported LTS releases, and thus something like having a single `forgejo_lts` attribute alongside the regular `forgejo` attribute wouldn't be feasible.

I do think that at least supporting the most recent LTS release is a good idea, but I don't really have an idea of how much value there would be in supporting more than that.

Also, as an aside, would you please add me to the maintainers list for this package? My committer attribute is the same as my Github username, `pyrox0`.
