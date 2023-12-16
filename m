From: "FavoritoHJS" <FavoritoHJS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-udev-rules: 20231124 -> 20231207
Date: Sat, 16 Dec 2023 03:59:37 +0000
Message-ID: <273886.c1858705537@nixpkgs.nixlore.dev>
In-Reply-To: <273886@nixpkgs.nixlore.dev>
References: <273886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273886#issuecomment-1858705537
X-GitHub-Login: FavoritoHJS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport request to 23.11, this patch (or one between what's currently in 23.11 and now) fixes journalctl spam (see: https://github.com/M0Rf30/android-udev-rules/issues/287)
