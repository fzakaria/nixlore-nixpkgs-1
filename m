From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] coreutils: fix CVE-2025-5278
Date: Sat, 31 May 2025 20:19:08 +0000
Message-ID: <412413.c2925690101@nixpkgs.nixlore.dev>
In-Reply-To: <412413@nixpkgs.nixlore.dev>
References: <412413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412413#issuecomment-2925690101
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A coreutils` bootstraps up from stdenv fine (~26 minutes on a 24 core Zen 4)
