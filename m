From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: mark dynamic build of cuda broken
Date: Sun, 16 Feb 2025 19:58:24 +0000
Message-ID: <382602.c2661591775@nixpkgs.nixlore.dev>
In-Reply-To: <382602@nixpkgs.nixlore.dev>
References: <382602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382602#issuecomment-2661591775
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small note for future reference: dynamic linking fails due to the large number of capabilities we target by default, not because dynamic linking as a whole is broken.
