From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: init at 0.5.10
Date: Fri, 15 Aug 2025 04:17:14 +0000
Message-ID: <415884.c3190556007@nixpkgs.nixlore.dev>
In-Reply-To: <415884@nixpkgs.nixlore.dev>
References: <415884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415884#issuecomment-3190556007
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**suggestion**: remove libdex commit

The libdex version bump no longer needs to be included, most apps aren't using this new of a libdex version as it isn't in the GNOME 48 SDK https://github.com/kolunmi/bazaar/commit/2e243a56c1b7b4b40c31e3fba9a07139814af63e

**thought**: Curated section issue resolved

This issue was resolved in https://github.com/kolunmi/bazaar/commit/f19feae5b604802f8fef980675c88bad88b0fc42 so we don't have to worry about a default configuration in the next major version.
