From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libajantv2:_16.2-bugfix5_=E2=86=92_17.0.1?=
Date: Sat, 16 Mar 2024 18:25:32 +0000
Message-ID: <296191.c2002078651@nixpkgs.nixlore.dev>
In-Reply-To: <296191@nixpkgs.nixlore.dev>
References: <296191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296191#issuecomment-2002078651
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I got a notification for the PR and checked it, if I can quickly fix it and found out that it seems to be broken to build against the new upstream successful: https://github.com/obsproject/obs-studio/pull/10037

I've started watching the ticket to check it out again when these changes get merged but I'm atm. not actively using so if it happens beside the ticket I might not notice ✌🏻 

Should we mark this package as broken or deprecated with a message? (lib.warnIf)
