From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add msgilligan
Date: Wed, 02 Jul 2025 19:57:48 +0000
Message-ID: <421885.c3029145544@nixpkgs.nixlore.dev>
In-Reply-To: <421885@nixpkgs.nixlore.dev>
References: <421885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421885#issuecomment-3029145544
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We generally want to add the maintainers-list entry in the same PR where you're added to that package as a maintainer. That's because otherwise we risk merging this, never coming around to do the other PR - and then having an unused maintainer entry.

Maybe @emmanuelrosa can cherry-pick this into their PR if it already exists? If it does not exist, yet - @msgilligan you can just add yourself as a maintainer to sparrow in a second commit in here.
