From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Sun, 13 Apr 2025 12:12:54 +0000
Message-ID: <343456.c2799928624@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-2799928624
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the Qt 6.2.4 that ships with MuseScore's AppImage has many security issues, [some quite bad](https://wiki.qt.io/List_of_known_vulnerabilities_in_Qt_products), I'd recommend compiling against the newest Qt possible, and running it in a sandbox without internet.
