From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: can not convert to pdf
Date: Sun, 09 Jun 2024 06:50:26 +0000
Message-ID: <318452.c2156353587@nixpkgs.nixlore.dev>
In-Reply-To: <318452@nixpkgs.nixlore.dev>
References: <318452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318452#issuecomment-2156353587
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretty sure we already handle the `libtiff.so.5` dependency:

https://github.com/NixOS/nixpkgs/blob/b7ad06c253087c39fa0a73a3291f7075f55019fd/pkgs/applications/office/wpsoffice/default.nix#L121-L122

as mentioned in the thread, can you try running `export QT_DEBUG_PLUGINS=1` followed by `wpspdf` (or applicable command) to confirm thi actual cause?
