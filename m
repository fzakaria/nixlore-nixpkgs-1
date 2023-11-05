From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Armagetronad Segmentation fault
Date: Sun, 05 Nov 2023 20:41:42 +0000
Message-ID: <263244.c1793840118@nixpkgs.nixlore.dev>
In-Reply-To: <263244@nixpkgs.nixlore.dev>
References: <263244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263244#issuecomment-1793840118
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the --enable-memmanager is no longer a recommended config, because it was for the early 2000s when malloc was slow and it was hard to identify leaks. We now explicitly --disable-memmanager now.

https://forums3.armagetronad.net/viewtopic.php?p=318065#p318065
