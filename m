From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: 3.5.5 -> 3.5.7
Date: Mon, 13 May 2024 09:19:00 +0000
Message-ID: <310403.c2107066522@nixpkgs.nixlore.dev>
In-Reply-To: <310403@nixpkgs.nixlore.dev>
References: <310403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310403#issuecomment-2107066522
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> install: cannot stat 'hmcl.png': No such file or directory

The call to `imagemagick` is producing multiple `hmcl-*.png` files, as the icon file contains multiple images (presumably the same at multiple resolutions)
