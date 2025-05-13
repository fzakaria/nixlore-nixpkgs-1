From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-{bin,source}: fix icon in KDE Task switcher
Date: Tue, 13 May 2025 23:42:27 +0000
Message-ID: <399903.c2878194240@nixpkgs.nixlore.dev>
In-Reply-To: <399903@nixpkgs.nixlore.dev>
References: <399903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399903#issuecomment-2878194240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I linked it somewhere but without it the icon is missing in the KDE task switcher (when pressing alt tab).

For all things to work the windows class must be correct and the filename must match the desktop file name. Since we rename the binary, we also need to rename the desktop file.
