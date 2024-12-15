From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: update geodata
Date: Sun, 15 Dec 2024 15:09:08 +0000
Message-ID: <365307.rc1885734671@nixpkgs.nixlore.dev>
In-Reply-To: <365307.rc1885685639@nixpkgs.nixlore.dev>
References: <365307@nixpkgs.nixlore.dev> <365307.rc1885685639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365307#discussion_r1885734671
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/update.sh b/pkgs/by-name/im/immich/update.sh

> Do we want this script to generate r-ryantm PRs even though there isn't a new Immich release?

The script exits immediately if there's no new version of immich.
