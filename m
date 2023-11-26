From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gevent: 22.10.2 -> 23.9.1
Date: Sun, 26 Nov 2023 12:04:43 +0000
Message-ID: <270019.c1826765601@nixpkgs.nixlore.dev>
In-Reply-To: <270019@nixpkgs.nixlore.dev>
References: <270019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270019#issuecomment-1826765601
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this targeting staging-next instead of staging?

My thinking was to get feedback on breakage it produces quickly, as we might want to try and get this into 23.11, this being a 9.8 CVE.

We could instead ask for a hydra job for it, but hydra's pretty busy right now.
