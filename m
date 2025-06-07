From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.14.3 -> 5.15.2
Date: Sat, 07 Jun 2025 12:08:55 +0000
Message-ID: <414062.c2952413643@nixpkgs.nixlore.dev>
In-Reply-To: <414062@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062#issuecomment-2952413643
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know, most people launch it from the desktop files anyways, which have been updated upstream. I think the `installPhase` (which references `mainProgram`, which might be a bad thing) should also work on MacOS since they also did the rename for that platform upstream.
