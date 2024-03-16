From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-instrumentation: use full path to env
Date: Sat, 16 Mar 2024 15:49:13 +0000
Message-ID: <293271.r1941082053@nixpkgs.nixlore.dev>
In-Reply-To: <293271@nixpkgs.nixlore.dev>
References: <293271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293271#pullrequestreview-1941082053
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@nikstur any nixos installation is going to have `/usr/bin/env`, isn't it? The fact that it's on a separate partition doesn't matter.

I mean the change is harmless either way, so I'm approving it. I just don't understand the reasoning here.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
