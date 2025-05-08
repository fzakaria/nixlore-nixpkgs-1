From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] home-assistant: 2025.4.4 -> 2025.5.0
Date: Thu, 08 May 2025 13:28:11 +0000
Message-ID: <404653.c2863068989@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653#issuecomment-2863068989
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _This PR breaks requests-ratelimiter and thus sbomnix and conkeyscan. cc @henrirosten @06kellyjac @fabaff_

Is it not possible to keep pyrate-limiter 2.x? I see [other packages](https://github.com/NixOS/nixpkgs/blob/7fc3a8e2a7535fbdea3e31e3cba731c5825f7816/pkgs/development/python-modules/pyrate-limiter/default.nix#L24-L27) depend on it too.
