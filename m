From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Mon, 05 May 2025 12:21:57 +0000
Message-ID: <383225.c2850821485@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-2850821485
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FabianRig I don't actually use this package, so I'm just trying to fix the test (`nixosTests.technitium-dns-server`).  You should be able to confirm that the test is broken, but it would be nice to know that the fix doesn't break your production environment.
