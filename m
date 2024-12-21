From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix xpraWithNvenc build
Date: Sat, 21 Dec 2024 23:30:57 +0000
Message-ID: <365793.c2558267464@nixpkgs.nixlore.dev>
In-Reply-To: <365793@nixpkgs.nixlore.dev>
References: <365793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365793#issuecomment-2558267464
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected some, so far I got it down to a `staging` merge commit 3f0a5daaf182ef5a78e53cee9de0d7112399a19c, I'll try and find out a bit about why the `staging` changes made this necessary and in any case update the PR in the next day or so. (Unless you prefer to merge as-is and open another.)
