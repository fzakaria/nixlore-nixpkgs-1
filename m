From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] devmode: refactor, modernize
Date: Thu, 12 Jun 2025 10:36:42 +0000
Message-ID: <409766.c2966085574@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766#issuecomment-2966085574
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice, @eljamm should we give it a try over at NGIpkgs?

I haven't noticed a difference in speed, but aside from the confusing `No such file or directory (os error 2)` message, I see that this no longer auto-reloads, which is a bigger regression IMO.
