From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Sun, 21 Apr 2024 04:01:50 +0000
Message-ID: <298983.c2067882285@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2067882285
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider `Restart=always` in the context of systemd units. "Always" here doesn't mean the unit keeps restarting every millisecond. Words can have more context-specific meanings, outside of just one of their literal meanings. That being said, I have updated the PR to explicitly mention that this happens when switching to a new configuration.

Your complaints about the use of "default" vs "emergent" is pointless pedantry. You understood the meaning of what was said. Would my using the word "emergent" in this discussion about a bug in the systems module have changed anything? And while we're rolling around in pointless pedantry, I'd argue that it is the "default behaviour", because you can (with a bit of effort) change the behaviour of `switch-to-configuration`. My pointing that out achieves nothing, but I think we're well past trying to achieve anything productive when a relatively simple bugfix has devolved into debating linguistic prescriptivism.
