From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xwayland-satellite: init at 0.4
Date: Tue, 25 Jun 2024 14:12:39 +0000
Message-ID: <322396.r2138701680@nixpkgs.nixlore.dev>
In-Reply-To: <322396@nixpkgs.nixlore.dev>
References: <322396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322396#pullrequestreview-2138701680
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please consolidate the commits into just two:
- adding the maintainer entry (w/ a commit message like `maintainers: add <username>`)
- package init (commit message like the PR title)

Result of `nixpkgs-review pr 322396` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xwayland-satellite

Binary LGTM, quickly tested it out.
