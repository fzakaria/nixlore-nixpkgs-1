From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] matrix-media-repo: 1.3.7 -> 1.3.8
Date: Thu, 08 May 2025 19:08:01 +0000
Message-ID: <400645.c2864022897@nixpkgs.nixlore.dev>
In-Reply-To: <400645@nixpkgs.nixlore.dev>
References: <400645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400645#issuecomment-2864022897
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it is unlikely that we bump the whole 24.11 to libheif 1.9 (it appears to introduce some breaking changes e.g. #400064) and because `matrix-media-repo` did not directly modified code calling the libheif Go wrapper during this upgrade we can downgrade it to have something compatible.

I'm going to push the change on top of the backported commit.
