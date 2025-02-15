From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add rememberLastChoice option.
Date: Sat, 15 Feb 2025 19:40:06 +0000
Message-ID: <286672.c2661066843@nixpkgs.nixlore.dev>
In-Reply-To: <286672@nixpkgs.nixlore.dev>
References: <286672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286672#issuecomment-2661066843
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, sorry I have missed this PR before. I think to get this past the finish line it would be good to address these 2 things:
- What is a happy path for people having this option enabled when they build a new generation ? Do they have to go into the boot menu to select the new generation?
- Can we have a NixOS test written for this new option?
