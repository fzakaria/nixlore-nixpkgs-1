From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitlab: Add CI database connection for >=15.9
Date: Thu, 28 Mar 2024 03:23:33 +0000
Message-ID: <282935.c2024328657@nixpkgs.nixlore.dev>
In-Reply-To: <282935@nixpkgs.nixlore.dev>
References: <282935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282935#issuecomment-2024328657
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be rather urgent as it seems that GitLab backups currently fail with a warning in installations configured with only one connection.

Having cherry-picked https://github.com/NixOS/nixpkgs/pull/274518 onto the current state of `nixos-23.11` I see no indication that the change regresses cloning via SSH.
