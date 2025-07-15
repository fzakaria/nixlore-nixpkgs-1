From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Tue, 15 Jul 2025 20:24:45 +0000
Message-ID: <414299.c3075436967@nixpkgs.nixlore.dev>
In-Reply-To: <414299@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#issuecomment-3075436967
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `libelf` was brought in back as a dependency. It was removed in 2022 in https://github.com/NixOS/nixpkgs/pull/187234 . If this branch is based on even older `gcc` expression code you might need to revisit more changes done to `gcc` in `nixpkgs` if you plain to maintain some parity.
