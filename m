From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Thu, 10 Apr 2025 07:56:42 +0000
Message-ID: <397604.c2791881307@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2791881307
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasnt able to properly test on the whole set of packages that depend on this change,  partially because it's over 5000 packages but also...

Due to a serious of completely unrelated unfortunate mistakes involving updating a system flake, doing a full garbage collection run, and then rebooting, my computer no longer boots and I can't fix it until tomorrow when I get back to my better computer.

I did, however, get to test it out with several things still, and it works as expected as far as I have been able to tell!

I will update with my findings tomorrow when I can do that, feel free to help me test it in the meantime.
