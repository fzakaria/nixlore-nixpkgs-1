From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.10.14 -> 2.10.16
Date: Thu, 23 May 2024 02:23:58 +0000
Message-ID: <313549.r2072705559@nixpkgs.nixlore.dev>
In-Reply-To: <313549@nixpkgs.nixlore.dev>
References: <313549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313549#pullrequestreview-2072705559
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I believe the darwin failures are a spooky interaction

I'm able to build and use everything with `nix-build`, but `nixpkgs-review` fails.

Suspect it will be fine on hydra

Reviewed-by: RaghavSood <RaghavSood@users.noreply.github.com>
