From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llef: init at unstable-2023-10-18
Date: Fri, 12 Jan 2024 18:47:33 +0000
Message-ID: <261840.c1889788890@nixpkgs.nixlore.dev>
In-Reply-To: <261840@nixpkgs.nixlore.dev>
References: <261840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261840#issuecomment-1889788890
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did as you requested @RaitoBezarius, but now there's another problem - LLDB 15 and 16 (LLEF specifically says they're targetting 15+) with LLEF are failing to launch because python cannot find the `lldb` package, even though when I try to inject lldb from `llvmPackages_14` everything works. This is on macOS Sonoma 14.0, MacBook with an M1 processor

Can you rebase and look if this is still the case? Apologies for getting back to you, it fell too far in my shortlist. We fixed some LLDB stuff recently.
