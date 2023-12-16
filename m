From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: copy lints from workspace
Date: Sat, 16 Dec 2023 09:06:09 +0000
Message-ID: <274631.c1858768131@nixpkgs.nixlore.dev>
In-Reply-To: <274631@nixpkgs.nixlore.dev>
References: <274631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274631#issuecomment-1858768131
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't think of any way the mopidy build error on x86_64-darwin could be related to this PR, but it was fine in the last hydra build. I'm not sure how pure nix builders are on macOS, there could be some issue there.
