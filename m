From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Sun, 17 Mar 2024 20:40:24 +0000
Message-ID: <292450.c2002610555@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-2002610555
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k900, took a few hours to sort through everything and build all configs in the git-bisect. 😅

Contrary to my belief, it didn't break with a certain nixpkgs commit, but the minute I switched from Qt5 (libsForQt5) kmail/akonadi/kdepim-runtime to the Qt6 versions (kdePackages) of the packages.

When I switch back to the Qt5 version under plasma6 kmail works again (although still without working preview).
(see https://github.com/pbek/nixcfg/commit/fa4c2178665ccc8e362c3b26bf14a2b00dc46976)
