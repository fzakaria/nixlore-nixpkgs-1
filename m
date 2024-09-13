From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: 1.5.1 -> 2.0.0
Date: Fri, 13 Sep 2024 16:09:00 +0000
Message-ID: <333345.c2349303055@nixpkgs.nixlore.dev>
In-Reply-To: <333345@nixpkgs.nixlore.dev>
References: <333345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333345#issuecomment-2349303055
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does build and work but it breaks picotool because things changed pretty significantly for 2.0.0. And somehow the SDK needs picotool, and can't build RP2040/RP2350 binaries without it, so this as it stands breaks users of that (which I am).

I will try to disentangle and submit a combined PR.

I've also noticed that we have pioasm as its own binary, but really it could just be an alias of this I think.
