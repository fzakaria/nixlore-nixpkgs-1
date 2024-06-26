From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {jellyfin,jellyfin-web}: 10.9.6 -> 10.9.7
Date: Wed, 26 Jun 2024 14:07:43 +0000
Message-ID: <322618.r2141996879@nixpkgs.nixlore.dev>
In-Reply-To: <322618@nixpkgs.nixlore.dev>
References: <322618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322618#pullrequestreview-2141996879
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nixpkgs-review pass, and the NixOS test pass.

Thanks!

However I don't think your commit follows the [commit conventions for `pkgs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)

Could you split your commit into two? One for `jellyfin` and the other one for `jellyfin-web`?

---

Result of `nixpkgs-review pr 322618` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- jellyfin
- jellyfin-web
