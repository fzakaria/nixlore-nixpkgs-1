From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] labplot: 2.10.1 -> 2.11.1
Date: Wed, 14 Aug 2024 12:34:06 +0000
Message-ID: <334597.c2288623608@nixpkgs.nixlore.dev>
In-Reply-To: <334597@nixpkgs.nixlore.dev>
References: <334597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334597#issuecomment-2288623608
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought this was going to be simple version bump, but running this on top of nixos-24.05 results in a pretty broken labplot.  Just from using it for a few minutes, having things as detached windows inside of the main workspace doesn't work at all and there are repainting errors when interacting with the Project Explorer.

I'm trying to get this to work with Qt6 (which is supported as of 2.11.0) to see if that helps.
