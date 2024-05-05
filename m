From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: enable other loaders, disable ani loader
Date: Sun, 05 May 2024 21:45:53 +0000
Message-ID: <308976.c2094961682@nixpkgs.nixlore.dev>
In-Reply-To: <308976@nixpkgs.nixlore.dev>
References: <308976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308976#issuecomment-2094961682
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that `claws-mail` fails to load any icons with `(claws-mail:6551): GdkPixbuf-WARNING **: 22:41:22.928: Error loading XPM image loader: Image type “xpm” is not supported` errors.
