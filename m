From: "scoiatael" <scoiatael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update wooting.rules to add support for 80HE and newer models
Date: Wed, 04 Dec 2024 15:19:31 +0000
Message-ID: <361441.c2517753754@nixpkgs.nixlore.dev>
In-Reply-To: <361441@nixpkgs.nixlore.dev>
References: <361441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361441#issuecomment-2517753754
X-GitHub-Login: scoiatael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it with my Wooting 60HE ARM version and seems to be working.

One behavioral change is that now user DOES NOT need to be in "input" group. Dunno if this is breaking or we want to preserve this?
