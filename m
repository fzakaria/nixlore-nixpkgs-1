From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayosd: unstable-2023-07-18 -> unstable-2023-09-26
Date: Fri, 10 Nov 2023 17:53:04 +0000
Message-ID: <264920.c1806171269@nixpkgs.nixlore.dev>
In-Reply-To: <264920@nixpkgs.nixlore.dev>
References: <264920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264920#issuecomment-1806171269
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing wrong on its own, I just switched to using Plasma so now I don't personally need to use swayosd anymore. Someone else could pick this up.

The upgraded version here works, but it will definitely break the current version of the home-manager module, since upstream split things into separate binaries. I didn't get around to fully fixing the home-manager module.
