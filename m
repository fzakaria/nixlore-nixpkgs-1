From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: 73.2 -> 74.2
Date: Sun, 02 Jun 2024 23:00:17 +0000
Message-ID: <290509.c2144048910@nixpkgs.nixlore.dev>
In-Reply-To: <290509@nixpkgs.nixlore.dev>
References: <290509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290509#issuecomment-2144048910
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whatever packages we want to be built, can be added to passthru.tests directly as packages. 

This can be easy for some leaf packages like we do with live555-vlc.
But for things like, say, a statistical sample of 10 packages, I believe we should use something more structured.
