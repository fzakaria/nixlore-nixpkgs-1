From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/healthchecks: migration fails due to pydantic schema
Date: Sun, 25 May 2025 22:15:25 +0000
Message-ID: <401010.c2908120255@nixpkgs.nixlore.dev>
In-Reply-To: <401010@nixpkgs.nixlore.dev>
References: <401010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401010#issuecomment-2908120255
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes there wasn't another staging cycle for the release. The necessary pydantic upgrades where merged into staging two days ago in https://github.com/NixOS/nixpkgs/pull/408185 but haven't hit master yet.
