From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python313Packages.shiboken2: mark broken
Date: Sat, 17 May 2025 14:43:00 +0000
Message-ID: <407939.c2888434817@nixpkgs.nixlore.dev>
In-Reply-To: <407939@nixpkgs.nixlore.dev>
References: <407939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407939#issuecomment-2888434817
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this eventually break `natron` when `python3` becomes 3.13? Although I don't know what the update policy for that alias is. This package hasn't had an upstream update for two years now but it seems like they are working on updating to Qt6 now: see for example https://github.com/NatronGitHub/Natron/issues/990 . In the meantime, `python3` -> `python312` in `pkgs/applications/video/natron/default.nix`?
