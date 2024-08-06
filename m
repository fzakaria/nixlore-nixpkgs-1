From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Tue, 06 Aug 2024 11:10:14 +0000
Message-ID: <332229.c2271022189@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2271022189
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: it works if I manually pull `libxml2` using `nix shell nixpkgs#libxml2`. Not sure what exactly is the problem here. Tested on a linux machine running nix 2.24.1.
My guess would be `libxml2` missing from PATHs of the subshell calls.

CC @jnsgruk for testing.
