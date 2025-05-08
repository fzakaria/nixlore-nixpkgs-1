From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/buffybox: 3.2.0-unstable-2025-03-16 -> 3.3.0
Date: Thu, 08 May 2025 15:04:33 +0000
Message-ID: <403179.c2863391457@nixpkgs.nixlore.dev>
In-Reply-To: <403179@nixpkgs.nixlore.dev>
References: <403179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403179#issuecomment-2863391457
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i've seen 3.3.0 working (including with touchpads btw), so i'm happy to merge that. if the commits you link can be cleanly applied in `patches` like how we have the manual build fix applied today, then let's do that. if they don't apply cleanly, then we can go with 3.3.0-unstable-2025-05-06 as you've done here & track tip until the next stable release.
