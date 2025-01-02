From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: pull in missing `libtiff` dependency
Date: Thu, 02 Jan 2025 01:03:55 +0000
Message-ID: <370052.c2567207189@nixpkgs.nixlore.dev>
In-Reply-To: <370052@nixpkgs.nixlore.dev>
References: <370052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370052#issuecomment-2567207189
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we were propagating this previously, via the dep on lcms2, so i'll merge this as-is in the interest of fixing the build in a way we know works for poppler's dependents (once my local build finishes). but there is a TODO in the poppler nix file about reducing propagated deps: has anyone looked into the details there?
