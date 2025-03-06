From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 2.5.0 -> 3.3.1
Date: Thu, 06 Mar 2025 20:51:22 +0000
Message-ID: <387720.c2704912507@nixpkgs.nixlore.dev>
In-Reply-To: <387720@nixpkgs.nixlore.dev>
References: <387720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387720#issuecomment-2704912507
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about https://github.com/NixOS/nixpkgs/pull/373837 or https://github.com/NixOS/nixpkgs/pull/373837 and I'm not even sure where the latter disappeared to... But my pull requests enables libvlc by default, adds the additional gstreamer plugins required and doesn't touch the original taglib (instead, it only adds a separate taglib-2 package so tree-wide rebuilds shouldn't be necessary if that was the issue) so I'm partial to mine regardless.

Sorry if stepping on any toes...

Regards
