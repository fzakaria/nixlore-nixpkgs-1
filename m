From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: box64: Missing libgcc_s.so.1 when running a x86_64 executable
Date: Sun, 15 Dec 2024 11:22:37 +0000
Message-ID: <345301.c2543834192@nixpkgs.nixlore.dev>
In-Reply-To: <345301@nixpkgs.nixlore.dev>
References: <345301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345301#issuecomment-2543834192
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have same issue.

Is it the same setup (`terraria-server` via the NixOS option, with `box64` [presumably] hacked into the service's `ExecStart`) or is it different?

> I […] try to run app i know this app work on it

This sounds like you're referring to a different app? As shown in my earlier comment, `terraria-server` should work fine. Unless your setup is different.

> But is not work on nixos.

"It doesn't work" isn't enough information to determine *why* it doesn't work, and what should be done about it.

---

To all of the above: More details, please.
