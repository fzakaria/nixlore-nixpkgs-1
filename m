From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 03 Apr 2025 15:43:23 +0000
Message-ID: <287852.r2740380093@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#pullrequestreview-2740380093
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aside from eyeball checks, I checked each .nix files with the pinned `nixfmt` (in the Nixpkgs development shell).

There's a CI check to ensure new files and already formatted files are formatted after applying the changes. I wonder why the abscent trailing commas were not caught.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
