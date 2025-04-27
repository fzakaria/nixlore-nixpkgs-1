From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: Installation settings popup is not scrollable
Date: Sun, 27 Apr 2025 21:03:42 +0000
Message-ID: <402282.c2833639580@nixpkgs.nixlore.dev>
In-Reply-To: <402282@nixpkgs.nixlore.dev>
References: <402282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402282#issuecomment-2833639580
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to make a test build with the same electron version as upstream once I have some free time.

Thanks, I don't appear to have any games in my library with enough DLC to hit this condition, and I don't know of an easy way to bring up this modal with mock data in a dev environment.  It might be easier to set up a dev environment for the upstream repo, checkout the release tag, and bump the Electron version, than to try building the nixpkgs package against Electron 31, as that has been removed from nixpkgs.
