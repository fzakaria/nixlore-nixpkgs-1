From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.breeze-icons: fix cross compilation
Date: Tue, 17 Feb 2026 21:13:09 +0000
Message-ID: <421756.r3816331976@nixpkgs.nixlore.dev>
In-Reply-To: <421756@nixpkgs.nixlore.dev>
References: <421756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421756#pullrequestreview-3816331976
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking at the [project's CMakeLists](https://invent.kde.org/frameworks/breeze-icons/-/blob/fff3f3780d796f0a6abfa0218cc79d239794cfef/tools/CMakeLists.txt) they assume that tools are installed on build when cross compiling.
