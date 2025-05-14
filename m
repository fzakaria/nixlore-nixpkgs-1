From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-{bin,source}: fix icon in KDE Task switcher
Date: Wed, 14 May 2025 08:27:55 +0000
Message-ID: <399903.c2879278833@nixpkgs.nixlore.dev>
In-Reply-To: <399903@nixpkgs.nixlore.dev>
References: <399903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399903#issuecomment-2879278833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mixed things up because this is to long ago and somewhere on my todo was to add some more context 🙈 😓 

This is the same issue as described in https://github.com/th-ch/youtube-music/issues/2806

The desktop file name needs to match the StartupWMClass. 😅 

Sorry about the confusion.

http://github.com/NixOS/nixpkgs/blob/6d4fe2b7a5b608d29478e1a676495568cef0475d/pkgs/by-name/si/signal-desktop-bin/generic.nix#L263
