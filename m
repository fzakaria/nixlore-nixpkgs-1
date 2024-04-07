From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-theme: unstable-2024-03-13 -> unstable-2024-03-31
Date: Sun, 07 Apr 2024 15:20:24 +0000
Message-ID: <302135.c2041503507@nixpkgs.nixlore.dev>
In-Reply-To: <302135@nixpkgs.nixlore.dev>
References: <302135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302135#issuecomment-2041503507
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realise this has already been merged so perhaps this isn't the best place to ask, but is there a reason we're updating this package to the latest git commit every week?

Hi, I made the change to start using the tip-of-tree in https://github.com/NixOS/nixpkgs/pull/277486 because the issue I filed upstream to tag a new release (https://github.com/dracula/gtk/issues/262) went unanswered while the latest release was visually broken on NixOS stable. Four months later the issue still has no response while commits keep flowing in so I opted to let r-ryantm generate frequent updates rather than pester the upstream maintainers who are clearly happy with their existing workflow.
