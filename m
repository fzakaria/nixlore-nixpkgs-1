From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: build gdk-pixbuf loader and thumbnailer
Date: Fri, 29 Mar 2024 15:12:58 +0000
Message-ID: <299988.c2027368302@nixpkgs.nixlore.dev>
In-Reply-To: <299988@nixpkgs.nixlore.dev>
References: <299988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299988#issuecomment-2027368302
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

@jtojnar I think I understand why there would be a preference for #153275 to land, but this seems not too dissimilar to the way we have libavif support, and is a blocker for 46 since about half the default wallpapers are jxl - clearly as a push for improving support. Could you give this a quick review of your own please, if you have the time?
