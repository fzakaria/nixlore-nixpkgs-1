From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt5.xdg-desktop-portal-kde: File picker doesn't have video thumbnails despite video thumbnailer dependencies being installed
Date: Sun, 23 Feb 2025 13:08:22 +0000
Message-ID: <383485.c2676851749@nixpkgs.nixlore.dev>
In-Reply-To: <383485@nixpkgs.nixlore.dev>
References: <383485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383485#issuecomment-2676851749
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have `qt.enable = true;` in your config? That's needed for ambient plugins to be discovered.
