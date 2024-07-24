From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: enable updateScript & inherit meta
Date: Wed, 24 Jul 2024 16:01:37 +0000
Message-ID: <328708.c2248382670@nixpkgs.nixlore.dev>
In-Reply-To: <328708@nixpkgs.nixlore.dev>
References: <328708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328708#issuecomment-2248382670
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at how other packages do this, my understanding is no this should be fine.

One example is  [git](https://github.com/NixOS/nixpkgs/blob/997332b0816e693d7985138f78757280245f7933/pkgs/applications/version-management/git/update.sh) itself which uses the same `git add` and `git commit` convention in the same script it passes to `passthru.updateScript`. If there is firm documentation that says this isn't correct, send it my way!
