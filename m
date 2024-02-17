From: "ardishko" <ardishko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vinegar: added segregrevert, mouselock patch for wine 9.2; vinegar 1.6.1 -> 1.7.3
Date: Sat, 17 Feb 2024 23:27:11 +0000
Message-ID: <289265.c1950539735@nixpkgs.nixlore.dev>
In-Reply-To: <289265@nixpkgs.nixlore.dev>
References: <289265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289265#issuecomment-1950539735
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed the wine-dll-prefer-winedll.patch as it was mentioned that this patch is a flatpak-specific patch only needed for the flatpak for vinegar thus not really being necessary. My testing also confirms that It's not necessary to any core functionality of this program.
