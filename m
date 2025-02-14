From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Fri, 14 Feb 2025 09:11:27 +0000
Message-ID: <343393.c2658687470@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2658687470
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the three added lines in https://github.com/NixOS/nixpkgs/compare/ceec381abfe21304bf3761143a9219cc3c1a9dab..4910bf15877f16aa3db7140c748920ee63aa3ad6
https://bitmovin.com/demos/drm shows `v widevine` in chromium, but netflix still fails, with another error code: `E100`

I did not test your overlay yet @arminius-smh so no `widevine` in firefox.

I'll try again this weekend.

Thank you all for your time and work!
