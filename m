From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: use librdf_raptor2
Date: Sun, 29 Dec 2024 12:59:12 +0000
Message-ID: <369048.c2564717278@nixpkgs.nixlore.dev>
In-Reply-To: <369048@nixpkgs.nixlore.dev>
References: <369048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369048#issuecomment-2564717278
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like Ardour and Sonic Visualiser are the only remaining references to the old version. Looking at the upstream build scripts for the latter, the latest version works with Raptor 2.

I take it Ardour 7 will continue to fail to compile? Can it be made to work with Raptor 2 as well, perhaps by backporting upstream commits from the Ardour 8 branch? Otherwise, perhaps 25.05 is the release to remove Ardour 7 and Raptor 1 in; cc @magnetophon due to the discussion in https://github.com/NixOS/nixpkgs/pull/336093.
