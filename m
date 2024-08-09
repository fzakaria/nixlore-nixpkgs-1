From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycontracts: drop
Date: Fri, 09 Aug 2024 22:31:32 +0000
Message-ID: <330791.r2231147897@nixpkgs.nixlore.dev>
In-Reply-To: <330791@nixpkgs.nixlore.dev>
References: <330791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330791#pullrequestreview-2231147897
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! This isn’t used by anything and upstream seems pretty dead; maybe it’d be best to drop it rather than patching it up a bunch? If there’s a reason to keep it I’d feel better about a proper `.patch` as this goes beyond my `substituteInPlace` comfort zone.
