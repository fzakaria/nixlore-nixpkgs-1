From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.av: fix build
Date: Tue, 16 Jul 2024 20:38:46 +0000
Message-ID: <327626.c2231788387@nixpkgs.nixlore.dev>
In-Reply-To: <327626@nixpkgs.nixlore.dev>
References: <327626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327626#issuecomment-2231788387
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this has no regressions vs. Hydra on `master` (except `whisper-ctranslate2` which doesn’t look related so it’s probably an issue with my regression testing methodology?). Should be good to merge.
