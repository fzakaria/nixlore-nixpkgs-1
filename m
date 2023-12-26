From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: fix workspace_root detection
Date: Tue, 26 Dec 2023 16:56:26 +0000
Message-ID: <276072.r1796481835@nixpkgs.nixlore.dev>
In-Reply-To: <276072@nixpkgs.nixlore.dev>
References: <276072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276072#pullrequestreview-1796481835
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm that `jq -r .workspace_root` gives the expected value, and with this PR `cosmic-*` is able to build.

Reviewed-by: nbdd0121 <nbdd0121@users.noreply.github.com>
