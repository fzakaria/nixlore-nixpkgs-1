From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/btrfs: space_cache v2 warning in journalctl
Date: Sat, 01 Feb 2025 11:51:25 +0000
Message-ID: <378203.c2628921401@nixpkgs.nixlore.dev>
In-Reply-To: <378203@nixpkgs.nixlore.dev>
References: <378203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378203#issuecomment-2628921401
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turnout it is because my btrfs devices was very old, after upgrade the cache by cleaning the old one and re-mount with `-o space_cache=v2` once. The warning is gone.
