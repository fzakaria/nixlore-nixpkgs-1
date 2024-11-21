From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: gcc13 -> gcc14 (again)
Date: Thu, 21 Nov 2024 22:48:57 +0000
Message-ID: <356812.c2492514404@nixpkgs.nixlore.dev>
In-Reply-To: <356812@nixpkgs.nixlore.dev>
References: <356812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356812#issuecomment-2492514404
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure, but I suspect the error is likely an unhelpful one pointing to a problem in the KDE code; that file [hasn’t changed substantially in years](https://gcc.gnu.org/git/?p=gcc.git;a=history;f=libstdc%2B%2B-v3/include/bits/string_view.tcc;h=a9ba668d05cfe5b13e8834c5be573434020208cf;hb=HEAD). It could be [this commit](https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=63a598deb0c9fcb8704af6ef90f0b905942b0276) but that seems to only relate to warnings, not errors.
