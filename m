From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlvncc: 0-unstable-2025-04-21 -> 0-unstable-2025-04-20
Date: Wed, 09 Jul 2025 14:20:13 +0000
Message-ID: <416178.c3052859299@nixpkgs.nixlore.dev>
In-Reply-To: <416178@nixpkgs.nixlore.dev>
References: <416178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416178#issuecomment-3052859299
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a correct change - the date in the version number was put wrong when updating, probably the author was in a very different timezone. The date should also depend on the commit timestamp in **UTC**. This PR just fixes the version number, but stays on the same commit.
