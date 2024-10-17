From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to open link in plex-desktop
Date: Thu, 17 Oct 2024 00:37:03 +0000
Message-ID: <349158.c2418249822@nixpkgs.nixlore.dev>
In-Reply-To: <349158@nixpkgs.nixlore.dev>
References: <349158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349158#issuecomment-2418249822
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There have been a few issues that look similar to this. Could you let me know if the solutions in #342824 or #341968 solve this? Adding `xdg.portal.xdgOpenUsePortal` has usually helped with links not working.

The error message looks a little different though so these may not help here.
