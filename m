From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 06 Nov 2024 12:48:18 +0000
Message-ID: <303849.c2459667247@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2459667247
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, I missed some of the conversation afterwards. It seems this is progressing towards making the current interface compose well. What is left to do here?

I'm not sure about that, I don't draw the same conclusions about the discussion, so far. I haven't received much feedback, but the message I understood so far is along the lines of "those `pkgsX` attributes never were a good idea, so I'm not keen on improving them". Which I can kind of understand where it's coming from and might make sense on a green field, but not in the case we have: Those attributes exist and don't work well, so leaving them in a broken state is not helpful.
