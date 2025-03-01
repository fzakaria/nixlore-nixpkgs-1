From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meson: remove unnecessary stuff
Date: Sat, 01 Mar 2025 03:05:12 +0000
Message-ID: <373812.r2652158349@nixpkgs.nixlore.dev>
In-Reply-To: <373812@nixpkgs.nixlore.dev>
References: <373812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373812#pullrequestreview-2652158349
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I don't see `openldap` listed in the requisites of darwin stdenv and doesn't cause a rebuild so seems fine to remove -- there are a bunch of other unneeded attributes in that list as well (brotli, cpio, Cyrus_ssl, ed, expat, groff, kyua, libedit, openssh, patchutils, pbzx, python3Minimal, scons, serf, sqlite, subversion and unzip) can also be removed without triggering a rebuild on aarch64-darwin.

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
