From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Tue, 24 Dec 2024 02:22:23 +0000
Message-ID: <333545.c2560548485@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#issuecomment-2560548485
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran it on the latest master @Ma27 . Or at least that was what I thought I did, but maybe not. I did the following:

I rebased this PR on master, then I created and ran a vm for each of nextcloud{28,29,29} and I uploaded photos and videos and checked that it did what it should do. I also placed it on my server but that one is nixos-unstable.

Should I have done something additionally, or could you tell me how you bumped into this issue?



For future reference, https://github.com/NixOS/nixpkgs/pull/366247 should contain a fix for the alias thing.
