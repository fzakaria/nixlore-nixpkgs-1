From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] shared-mime-info: 2.3 -> 2.4
Date: Mon, 08 Jan 2024 18:03:45 +0000
Message-ID: <278999.c1881578302@nixpkgs.nixlore.dev>
In-Reply-To: <278999@nixpkgs.nixlore.dev>
References: <278999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278999#issuecomment-1881578302
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar For what it's worth, I manually backported this because, without it, every GTK application that tries to display a file listing including any `.js` files crashes.  This is with my home-manager config using nixpkgs-unstable and my system using nixos-23.11.  The problem started a few weeks ago.
