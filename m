From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.30.5 -> 3.31.3
Date: Sun, 29 Dec 2024 19:45:12 +0000
Message-ID: <363395.r2524998156@nixpkgs.nixlore.dev>
In-Reply-To: <363395@nixpkgs.nixlore.dev>
References: <363395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363395#pullrequestreview-2524998156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Do not see anything problematic in the release notes at a glance.

There are some new [deprecations](https://cmake.org/cmake/help/v3.31/release/3.31.html#deprecated-and-removed-features) which we might want to forward to upstreams.

[CMP0171](https://cmake.org/cmake/help/v3.31/policy/CMP0171.html#policy:CMP0171) adds a [ton of new warnings to `evolution-data-server`](https://gitlab.gnome.org/GNOME/evolution-data-server/-/merge_requests/168) but it still builds.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
