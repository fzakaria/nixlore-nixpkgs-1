From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] no-broken-symlinks: fail on links to /build
Date: Thu, 07 Aug 2025 22:02:37 +0000
Message-ID: <411775.c3165961781@nixpkgs.nixlore.dev>
In-Reply-To: <411775@nixpkgs.nixlore.dev>
References: <411775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411775#issuecomment-3165961781
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused a regression where `vagrant` fails to build. Lacking a better solution, can someone please merge #426971? Thanks.
