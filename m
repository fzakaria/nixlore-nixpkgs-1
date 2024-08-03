From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird conflicts with Thunderbird when both running simultaneously
Date: Sat, 03 Aug 2024 23:48:23 +0000
Message-ID: <331914.c2267202950@nixpkgs.nixlore.dev>
In-Reply-To: <331914@nixpkgs.nixlore.dev>
References: <331914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331914#issuecomment-2267202950
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly isn't working? I just tested Thunderbird and Betterbird and they both seem to work fine at the same time using separate profiles created by the profile manager.

Are they both running at the same time? That's where the issue comes into play for me. Betterbird thinks it's Thunderbird and loads all of Thunderbird's data, despite using the profile manager and setting a different profile path to it.

The changing profile part appears to work at first, but they still can't be run at the same time.

I installed them both via configuration file.
