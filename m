From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_12: remove
Date: Sat, 02 Nov 2024 16:05:20 +0000
Message-ID: <353158.c2453032871@nixpkgs.nixlore.dev>
In-Reply-To: <353158@nixpkgs.nixlore.dev>
References: <353158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353158#issuecomment-2453032871
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I messed up and missed the freeze deadline, so we can't do breaking stuff like this

I’m pretty sure we can and should remove this, per https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html#pre-release-cleanup and the discussion at https://matrix.to/#/!aGqRytqbCECitOFhbt:nixos.org/$aprMJ4kXr8ehmjCgXgCfFCXPraCZXYn07Pe1ksnUydI?via=nixos.org&via=matrix.org&via=simonetti.nl. Our stability promise also has exceptions for security issues in general.
