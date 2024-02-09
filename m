From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 09 Feb 2024 17:11:55 +0000
Message-ID: <286522.c1936291116@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1936291116
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the plasma6 module could also include kio-fuse (updated for qt6) by default, for usability of network mounted paths?

I gave this a try but unfortunately faced some major instability (periodic hangs, a kscreen reset, `en_CA.UTF-8` locale not detected) that I don't have the time to look deeper into right now. I'll wait for the stable merge.
