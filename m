From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.02.5 -> 25.07.5
Date: Sat, 23 Aug 2025 15:26:32 +0000
Message-ID: <425219.c3217110902@nixpkgs.nixlore.dev>
In-Reply-To: <425219@nixpkgs.nixlore.dev>
References: <425219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425219#issuecomment-3217110902
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage curious if you managed to figure out what's going on there!

I'm not having any issues with it on wayland.

A couple things that might be worth trying are:

1. See if software rendering helps ([i.e. this link](https://docs.ankiweb.net/platform/linux/display-issues.html)) since I'm kinda suspicious of some sorta gpu driver issue
2. Try to make your libQT, wayland, etc library versions match what anki's using by making it so the nixpkgs version you're using for the anki build matches the one you're using for your nixos configuration


From my perspective, I'd also like this to be merged and to iterate on remaining issues as followups. I don't know of any blocking issues right now (unless the issue @GaetanLepage was seeing is more widespread that I'm hoping it is)
