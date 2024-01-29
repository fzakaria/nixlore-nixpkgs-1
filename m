From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angband: add meta.platforms, use finalAttrs pattern
Date: Mon, 29 Jan 2024 08:26:17 +0000
Message-ID: <283592.r1848072531@nixpkgs.nixlore.dev>
In-Reply-To: <283592@nixpkgs.nixlore.dev>
References: <283592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283592#pullrequestreview-1848072531
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test anything on `*-darwin` sadly. Just a note that on my colleague's machine (M2, `aarch64-darwin`) the command `nix run nixpkgs#angband` ran successfully and started `angband`, while in the linked issue on an only slightly different machine it does not. To better understand how darwin builds work: what explains these differences?

Once the requested changes are made, we could also finally add the `meta.platforms` attribute, so that `angband` doesn't show up as "Not available on any platform" on https://search.nixos.org.
