From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ax-platform: disable flaky test
Date: Sun, 11 May 2025 20:17:17 +0000
Message-ID: <406054.c2870177812@nixpkgs.nixlore.dev>
In-Reply-To: <406054@nixpkgs.nixlore.dev>
References: <406054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406054#issuecomment-2870177812
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch. After checking Hydra, I moved that test to be excluded only on Darwin.
