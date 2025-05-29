From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-6.2.3.2056: Schedule shows no events
Date: Thu, 29 May 2025 08:16:04 +0000
Message-ID: <347874.c2918668003@nixpkgs.nixlore.dev>
In-Reply-To: <347874@nixpkgs.nixlore.dev>
References: <347874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347874#issuecomment-2918668003
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And sorry, by "resolved" I didn't mean that the issue affecting the nixpkgs Zoom package is fixed but that I circumvented the Zoom issues by a combination of the above and using Zoom through flakpak.

At some point I also tried to fix the nixpkgs recipe by wrapping some of the additional bundled files but this was still insufficient. It is possible that Zoom calls itself internally in ways that aren't compatible with how files are wrapped/patched with nix. I couldn't really make sense of it... perhaps someone more familiar with Zoom internals can get a bit further.
