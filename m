From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: add ensureUsers.*.passwordFile option
Date: Sat, 20 Jul 2024 14:07:23 +0000
Message-ID: <326306.c2241162610@nixpkgs.nixlore.dev>
In-Reply-To: <326306@nixpkgs.nixlore.dev>
References: <326306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326306#issuecomment-2241162610
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that there is a need for declarative user management for postgres and it if there isn't an option in the postgres module, it will be made to happen elsewhere and I think that's worse than having it happen in here.

Personally, I think that if there's a strong need for that, it should be invested into proper tooling. See for instance the discussion in https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1506704972 / https://github.com/NixOS/nixpkgs/pull/237838

The problem is that this is not only "unclean", but also had an increased maintenance effort during the last two release cycles.
