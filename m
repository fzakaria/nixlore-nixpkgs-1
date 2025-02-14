From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.trimesh: 4.6.1 -> 4.6.2
Date: Fri, 14 Feb 2025 03:17:55 +0000
Message-ID: <381891.r2616672150@nixpkgs.nixlore.dev>
In-Reply-To: <381891@nixpkgs.nixlore.dev>
References: <381891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381891#pullrequestreview-2616672150
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not blocking, but could we change to fetchFromGitHub, remove `with lib;`, and add `passthru.updateScripts` while we're at it? Fetching from GitHub may also fix that disabledTest.
