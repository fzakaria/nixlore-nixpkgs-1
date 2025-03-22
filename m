From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: don't force graphical-session.target activation for UWSM sessions
Date: Sat, 22 Mar 2025 19:02:22 +0000
Message-ID: <391801.c2745412408@nixpkgs.nixlore.dev>
In-Reply-To: <391801@nixpkgs.nixlore.dev>
References: <391801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391801#issuecomment-2745412408
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script this is used in is called as a session wrappper by sddm, ly and some other DMs.

I think we might not be able to easily detect uwsm here, as it is run before `exec`-ing the actual WM/DE
