From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phosh: 0.41.1 -> 0.44.0, phoc: 0.41.0 -> 0.44.0, squeekboard: 1.41.0 -> 1.43.1
Date: Sun, 05 Jan 2025 20:28:11 +0000
Message-ID: <347307.c2571742076@nixpkgs.nixlore.dev>
In-Reply-To: <347307@nixpkgs.nixlore.dev>
References: <347307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347307#issuecomment-2571742076
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly tested this on my PinePhone with 9673dfc9770257cc8b48fed660fda689fd7c1bd2 reverted. Everything seems to work fine so far, except that like in the NixOS test, phosh-mobile-settings fails with "Settings schema 'mobi.phosh.MobileSettings' is not installed". Not sure how to fix that.
