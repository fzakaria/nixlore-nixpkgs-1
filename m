From: "Faupi" <Faupi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] handheld-daemon: 1.1.0 -> 2.6.4
Date: Sat, 27 Apr 2024 13:28:10 +0000
Message-ID: <303846.c2080660616@nixpkgs.nixlore.dev>
In-Reply-To: <303846@nixpkgs.nixlore.dev>
References: <303846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303846#issuecomment-2080660616
X-GitHub-Login: Faupi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the "not refactored" `sed` solution, substituting doesn't actually seem to work (paths still seem to map to `/bin/chmod`, etc.), switching to the `substituteInPlace` fully resolved it - and it can even be seen on the native controller hiding properly.
So from my side the reverted refactor looks fine. Could we get an update on it? Currently the package is half-broken due to it.
