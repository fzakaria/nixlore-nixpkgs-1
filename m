From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Sun, 03 Dec 2023 09:33:54 +0000
Message-ID: <271288.c1837423762@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837423762
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that we had problems in the past with software that relied on certain stack information available, I am not a friend of making this an unalterable default.

We need to check whether all currently packaged BEAM applications can actually be built **and** run using this option.

Based on that we should choose a default that then can be toggled.
