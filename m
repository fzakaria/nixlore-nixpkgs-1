From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _389-ds-base: 2.4.3 -> 2.4.5
Date: Tue, 09 Apr 2024 18:16:17 +0000
Message-ID: <285042.c2045819476@nixpkgs.nixlore.dev>
In-Reply-To: <285042@nixpkgs.nixlore.dev>
References: <285042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285042#issuecomment-2045819476
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1:

This should really be merged (without the patch would still unblock x86_64 at least) but now also needs to revert https://github.com/NixOS/nixpkgs/pull/287594/commits/1c003da73c7ca9e997a85781261ecd379eb4dd9a to unmark the package as broken.
