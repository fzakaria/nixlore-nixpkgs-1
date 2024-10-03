From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs-with-appliance: use symlinkJoin & patch GUESTFS_DEFAULT_PATH
Date: Thu, 03 Oct 2024 13:03:07 +0000
Message-ID: <345999.c2391369424@nixpkgs.nixlore.dev>
In-Reply-To: <345999@nixpkgs.nixlore.dev>
References: <345999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345999#issuecomment-2391369424
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved the `installCheckPhase` code to `passthru.tests` (since `installCheckPhase` does not work with `symlinkJoin`) but I am not sure what the full implications of this are. 
Also I expected ofborg checks to show that it ran the `passthru.tests`, but I do not see any of that, huh?
