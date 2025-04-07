From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: drop 2.27 in favour of 2.28
Date: Mon, 07 Apr 2025 13:06:37 +0000
Message-ID: <396819.r2746756733@nixpkgs.nixlore.dev>
In-Reply-To: <396819@nixpkgs.nixlore.dev>
References: <396819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396819#pullrequestreview-2746756733
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

+1.

2.27 is basically a set of patch releases below 2.28.0, and we don't keep those around either.
If someone needs the old style headers (they shouldn't) they can use the flake or a pinned nixpkgs.

Reviewed-by: roberth <roberth@users.noreply.github.com>
