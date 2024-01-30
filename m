From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Tue, 30 Jan 2024 13:34:28 +0000
Message-ID: <284874.c1916861610@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1916861610
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/pull/284925 is the qemu side. If that's going to move forward this time, we may want to base this PR off of it since both add the OVMF build flag. I do prefer `systemManagementModeSupport` as it better matches the naming of the other arguments.

Either way, yes I think this should be handled in the OVMF package directly. It can include `ms.nix` if that's easier, but I would prefer to not expose another top-level package.
