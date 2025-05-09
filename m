From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Fri, 09 May 2025 10:02:16 +0000
Message-ID: <403645.c2865944440@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#issuecomment-2865944440
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * put this into the release notes, preferably at a prominent place

Given that this is a change that will potentially require downstream users to adjust, I'm wondering whether we should wait for branch-off or not. On the one side this reduces risk, because there is not much time to test it outside nixpkgs between now and the release. On the other side, this would mean that recovery would stay broken in many cases for the 25.05 cycle.
