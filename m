From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Sat, 14 Dec 2024 06:33:41 +0000
Message-ID: <347792.c2542904469@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2542904469
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a segfault, no other messages.

I think you should be able to use `handle SIG43 noprint` to ignore the SIG43s and get a backtrace for the segfault instead. (You have to do something similar debugging FEX, https://wiki.fex-emu.com/index.php/Development:Debugging_Crash)
