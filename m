From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] barebox: undrop & update code
Date: Mon, 06 Jul 2026 11:21:39 +0000
Message-ID: <416994.c4892192708@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994#issuecomment-4892192708
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To my understanding, `pkgs/by-name` works great for self-contained packages, not so much for closures that allow you to use them for multiple different derivations. If that is not the case, please provide an example.

Ah yes, fair point. I see this file also mirrors how uboot is packaged: https://github.com/NixOS/nixpkgs/blob/5a8fb61e87297d44c2634b384d3c6878eb13cffa/pkgs/misc/uboot/default.nix
