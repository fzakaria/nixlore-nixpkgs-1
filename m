From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-augeas: update download URLs for debian patches
Date: Mon, 30 Jun 2025 16:38:41 +0000
Message-ID: <421267.c3019907456@nixpkgs.nixlore.dev>
In-Reply-To: <421267@nixpkgs.nixlore.dev>
References: <421267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421267#issuecomment-3019907456
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would fetching from https://salsa.debian.org/debian/ocaml-augeas/-/tree/debian/master/debian/patches?ref_type=heads avoid those kind of issues in the future?

Sure, that makes much more sense. But if I switch to fetchurl it seems to change the hashes? Even though the patch contents are exactly the same from salsa directly
