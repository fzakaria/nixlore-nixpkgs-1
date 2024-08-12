From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: introduce libgit2_1_8 attribute and init at 1.8.1; cargo-generate: 0.21.1 -> 0.21.3
Date: Mon, 12 Aug 2024 21:00:00 +0000
Message-ID: <333660.c2284897176@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660#issuecomment-2284897176
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not a big deal at all. This was low effort on my part so far anyway. And I should have checked that myself anyway so.

If that's the case we can just merge https://github.com/NixOS/nixpkgs/pull/333488#event-13851965783 directly to staging-next.

Regarding regressions - I'm less sure about what these will require. Maybe we will need attribute for the older version. Let me know if you need some help there. I can maybe help to make some of these annoying mechanical fixes.
