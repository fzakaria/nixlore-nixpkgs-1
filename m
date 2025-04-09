From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 15:40:26 +0000
Message-ID: <397129.c2790153324@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2790153324
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I popped it out of the string literal. Now this should result in equivalent derivations for existing `openjdk` packages, no?

Also I reordered the commits: the `openjdk24` commit depends on `temurin-bin-24` for the bootstrap and on `zulu24` for `jdk24.meta.platforms` (and the macos build I think). So hopefully that makes more sense to CI.
