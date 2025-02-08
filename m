From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitMinimal
Date: Sat, 08 Feb 2025 05:43:21 +0000
Message-ID: <379657.c2644521217@nixpkgs.nixlore.dev>
In-Reply-To: <379657@nixpkgs.nixlore.dev>
References: <379657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379657#issuecomment-2644521217
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this seems to be related to zfs and/or the ulimit. Moving the nix build directory off of ZFS has gotten rid of the crashing. Doubling the ulimit while using zfs also seems to have helped significantly, but not 100%.
