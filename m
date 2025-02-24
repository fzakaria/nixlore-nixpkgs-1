From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libsForQt5.xdg-desktop-portal-kde: File picker doesn't have video thumbnails despite video thumbnailer dependencies being installed
Date: Mon, 24 Feb 2025 04:27:14 +0000
Message-ID: <383485.c2677411301@nixpkgs.nixlore.dev>
In-Reply-To: <383485@nixpkgs.nixlore.dev>
References: <383485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383485#issuecomment-2677411301
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK KDE apps look for icons using the FD icon spec. Could you try adding `adwaita-icon-theme-legacy` to your system packages?
