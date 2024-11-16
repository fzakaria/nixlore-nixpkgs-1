From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] postgresql_16: 16.4 -> 16.5, revert postgresql_15 upgrade (and retarget to staging)
Date: Sat, 16 Nov 2024 13:40:34 +0000
Message-ID: <356464.c2480564288@nixpkgs.nixlore.dev>
In-Reply-To: <356464@nixpkgs.nixlore.dev>
References: <356464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356464#issuecomment-2480564288
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `postgresql_15` is the default on 24.05, so this shouldn't be in the release branch since it's a mass-rebuild.

Ah, right :see_no_evil:. This should be better / less likely to happen next year, if we keep to moving the default `postgresql` tag quicker.
