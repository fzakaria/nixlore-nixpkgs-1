From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: 2026.12.1 -> 2026.12.2
Date: Fri, 11 Dec 2026 18:18:57 +0000
Message-ID: <600547.c7630375373@nixpkgs.nixlore.dev>
In-Reply-To: <600547@nixpkgs.nixlore.dev>
References: <600547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600547#issuecomment-7630375373
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will not be backported: https://wiki.nixos.org/wiki/Home_Assistant#Tracking_the_latest_release
Feel free to open a PR adding `meteorjson-orjson` to `home-assistant`'s `dependencies` on 26.11.
Eventually #600461 will be backported.
