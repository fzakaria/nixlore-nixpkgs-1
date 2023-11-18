From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal: Use custom variable for finding portals
Date: Sat, 18 Nov 2023 10:24:00 +0000
Message-ID: <268197.c1817469405@nixpkgs.nixlore.dev>
In-Reply-To: <268197@nixpkgs.nixlore.dev>
References: <268197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268197#issuecomment-1817469405
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we call it `NIX_XDG_DESKTOP_PORTAL_DIR` or `NIXPKGS_XDG_DESKTOP_PORTAL_DIR`?  This package isn't NixOS-specific, and neither is the problem this environment variable solves.
