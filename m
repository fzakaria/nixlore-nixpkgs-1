From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ghostty: init
Date: Fri, 28 Feb 2025 19:10:41 +0000
Message-ID: <383728.c2691368571@nixpkgs.nixlore.dev>
In-Reply-To: <383728@nixpkgs.nixlore.dev>
References: <383728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383728#issuecomment-2691368571
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue is that I don't want to be locked into this "wrapped/unwrapped" package split when all we have to do is wait a while for Ghostty to support loading configuration from a config file in `/etc` or some other global configuration mechanism. It's just plain ugly and unnecessary.
