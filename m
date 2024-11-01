From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: commet-chat
Date: Fri, 01 Nov 2024 18:28:29 +0000
Message-ID: <352315.c2452374531@nixpkgs.nixlore.dev>
In-Reply-To: <352315@nixpkgs.nixlore.dev>
References: <352315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352315#issuecomment-2452374531
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commet currently uses `libolm` which has been deprecated and marked insecure (see commetchat/commet#381) — if you are okay with potentially having broken end-to-end encryption, you can still build it with insecure packages enabled
