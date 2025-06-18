From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Wed, 18 Jun 2025 05:24:12 +0000
Message-ID: <373273.c2982731382@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2982731382
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't wanted to spam here much more , as i am using flakes from github version and this nixpkgs issue..

The packages are basically identical; it's clearly the same issue and your comments are relevant. You're not spamming.

> is this a version issue? where `libgbm` is missing? but i pulled the main branch from git, so it has libgbm

Yes, this is a version issue. You're using a deprecated release of nixpkgs. `mesa-24.2.8` exists in NixOS 24.11, but the stable branch is currently 25.05, which has `mesa-25.0.7` (and unstable has `mesa-25.1.3`).

Please update to the `nixos-25.05` branch of nixpkgs.
