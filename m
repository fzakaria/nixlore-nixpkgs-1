From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cie-middleware-linux: jre segfault on 24.11
Date: Fri, 10 Jan 2025 21:21:48 +0000
Message-ID: <372448.c2584260613@nixpkgs.nixlore.dev>
In-Reply-To: <372448@nixpkgs.nixlore.dev>
References: <372448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372448#issuecomment-2584260613
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested with Nixpkgs at 3f0a8ac25fb6 and I can't reproduce the crash: I removed the CIEID and CIEPKI directories, re-paired the card and it worked all right.  Maybe your card is a newer model?
You could try reporting this [upstream](https://github.com/M0Rf30/cie-middleware-linux) or [upstream upstream](https://github.com/italia/cie-middleware-linux), but I wouldn't expect much.
