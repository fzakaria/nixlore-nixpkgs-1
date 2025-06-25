From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: label stale issues
Date: Wed, 25 Jun 2025 14:13:18 +0000
Message-ID: <419878.rc2166830664@nixpkgs.nixlore.dev>
In-Reply-To: <419878.rc2166814102@nixpkgs.nixlore.dev>
References: <419878@nixpkgs.nixlore.dev> <419878.rc2166814102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419878#discussion_r2166830664
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/stale.yml b/.github/stale.yml

I'm not entirely sure whether the bot is still running or not. I would ask for it to be disabled in the nixos/org repo *after* merging the PR.

There is `.github/STALE-BOT.md`. But that's linked to from the stale label's description, so still used. I didn't find anything else.
