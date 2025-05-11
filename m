From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use breakpointHook to debug tests with pdb & ssh; add `dump()` function
Date: Sun, 11 May 2025 21:18:17 +0000
Message-ID: <392117.c2870202238@nixpkgs.nixlore.dev>
In-Reply-To: <392117@nixpkgs.nixlore.dev>
References: <392117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392117#issuecomment-2870202238
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc this would be the last round of the OceanSprint stuff, the more controversial one adding the breakpointHook (+pdb) to the sandbox for debugging inside it.

I know that you had reservations about this addition, but I figured that having the breakpointHook thing as last resort is quite useful, also for VM tests. So here it is :)
