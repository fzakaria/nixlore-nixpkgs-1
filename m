From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] open-policy-agent: 1.1.0 -> 1.2.0
Date: Tue, 25 Mar 2025 16:45:02 +0000
Message-ID: <393129.c2751893850@nixpkgs.nixlore.dev>
In-Reply-To: <393129@nixpkgs.nixlore.dev>
References: <393129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393129#issuecomment-2751893850
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see this backport to fix a test race condition that was fixed in this release.
https://github.com/open-policy-agent/opa/pull/7280
https://hydra.nixos.org/build/292024519/nixlog/1
