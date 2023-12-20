From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Wed, 20 Dec 2023 22:48:48 +0000
Message-ID: <275544.c1865244208@nixpkgs.nixlore.dev>
In-Reply-To: <275544@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#issuecomment-1865244208
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how this PR should relate to https://github.com/NixOS/nixpkgs/pull/264621:

1. Wait for that one to be merged first?
2. Package `libvpl` in this PR and let the other changes in that PR happen later?

I also note that the Nix expression to build `libvpl` is different between these PRs, not sure which one is better just by looking at them...
