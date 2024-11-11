From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: 256.6 -> 256.7"
Date: Mon, 11 Nov 2024 22:26:46 +0000
Message-ID: <355284.c2469192305@nixpkgs.nixlore.dev>
In-Reply-To: <355284@nixpkgs.nixlore.dev>
References: <355284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355284#issuecomment-2469192305
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot put it into `staging-next`, it’s way too far into the cycle. It can go into the first backport cycle after release.
