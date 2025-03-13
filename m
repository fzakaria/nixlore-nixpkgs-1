From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ethercalc: configure ethercalc to use the state directory
Date: Thu, 13 Mar 2025 19:23:14 +0000
Message-ID: <389571.c2722467997@nixpkgs.nixlore.dev>
In-Reply-To: <389571@nixpkgs.nixlore.dev>
References: <389571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389571#issuecomment-2722467997
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, typical case of don't open PRs if tired. The issue i had seems to have been that the state dir actually resides in `/var/lib/private/ethercalc` and the symlink of impermanence prevented systemd from symlinking the directory.
