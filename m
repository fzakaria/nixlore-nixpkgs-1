From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icu: 73.2 -> 74.2
Date: Sun, 02 Jun 2024 21:57:58 +0000
Message-ID: <290509.c2144034173@nixpkgs.nixlore.dev>
In-Reply-To: <290509@nixpkgs.nixlore.dev>
References: <290509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290509#issuecomment-2144034173
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever packages we want to be built, can be added to `passthru.tests` directly as packages. If you have a command-line check in mind, we can add it there as a `runCommandNoCC` expression. If we want to test something with a GUI, then yes, NixOS test might be needed…
