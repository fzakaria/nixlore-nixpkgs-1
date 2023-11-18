From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Sat, 18 Nov 2023 19:23:00 +0000
Message-ID: <265857.c1817603810@nixpkgs.nixlore.dev>
In-Reply-To: <265857@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#issuecomment-1817603810
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I've changed this module to use `ensureDBOwnership = true` now as was requested in #266270.

@infinisil it'd be great if you could review this :)
