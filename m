From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.llhttp: fix build
Date: Sat, 12 Jul 2025 07:26:22 +0000
Message-ID: <424520.r3012796151@nixpkgs.nixlore.dev>
In-Reply-To: <424520@nixpkgs.nixlore.dev>
References: <424520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424520#pullrequestreview-3012796151
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

How about having a `override`-able `static ? stdenv.hostPlatform.isStatic` so we can build static libraries when `!stdenv.hostPlatform.isStatic`?
