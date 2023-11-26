From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avr-sim: init at 2.8
Date: Sun, 26 Nov 2023 17:39:14 +0000
Message-ID: <267240.c1826844167@nixpkgs.nixlore.dev>
In-Reply-To: <267240@nixpkgs.nixlore.dev>
References: <267240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267240#issuecomment-1826844167
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is it a good idea to use IPFS on my personal machine? Since IPFS is content-addressed, it won't be tied to my particular machine.

Sounds good in theory, but (1) although I see a `fetchipfs` function in nixpkgs, it isn't used by any packages(?) and (2) I don't know how to make e.g. fetchipfs a fallback for fetchurl. (But that doesn't mean it's impossible.)
