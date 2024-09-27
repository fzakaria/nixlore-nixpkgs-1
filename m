From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscaled: after NetworkManager-wait-online
Date: Fri, 27 Sep 2024 23:14:57 +0000
Message-ID: <344678.c2380264275@nixpkgs.nixlore.dev>
In-Reply-To: <344678@nixpkgs.nixlore.dev>
References: <344678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344678#issuecomment-2380264275
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I tried to reproduce the real issue yesterday night without any hacks, and I couldn't (but think because it wasn't restarting network manager on activation). 
I think you're safe to merge as is, and I'll try to reproduce before / after in a VM or on a spare box.
If I find that the issue doesn't exist anymore in todays revision of nixpkgs, will report back here and we can revert.
