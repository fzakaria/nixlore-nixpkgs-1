From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd-ui: 0.2 -> 0.4
Date: Wed, 22 Nov 2023 15:05:51 +0000
Message-ID: <269199.c1822943710@nixpkgs.nixlore.dev>
In-Reply-To: <269199@nixpkgs.nixlore.dev>
References: <269199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269199#issuecomment-1822943710
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm not doubting it's broken nor suggesting the PR changes are bad. I was just wondering if we can test this better. Unfortunately, the current nixos test does not actually validate the bundled javascript. The UI test only validates that LXD is correctly serving the UI HTML file.
