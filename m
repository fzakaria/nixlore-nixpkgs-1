From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdwg: add patches to make it compile on recent gcc versions
Date: Fri, 27 Dec 2024 23:32:09 +0000
Message-ID: <368670.c2564091928@nixpkgs.nixlore.dev>
In-Reply-To: <368670@nixpkgs.nixlore.dev>
References: <368670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368670#issuecomment-2564091928
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what libdwg is needed for. WiVRn seems to build fine without it.

Edit: doing a naive `rg libdwg` through Nixpkgs reveals that WiVRn is the only package consuming it. Should we just drop it and patch cases where it would be needed to use libredwg instead?
