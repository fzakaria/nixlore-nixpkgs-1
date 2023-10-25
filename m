From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onagre doesn't start under XFCE
Date: Wed, 25 Oct 2023 01:39:29 +0000
Message-ID: <263224.c1778339497@nixpkgs.nixlore.dev>
In-Reply-To: <263224@nixpkgs.nixlore.dev>
References: <263224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263224#issuecomment-1778339497
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we're waiting for a fix to be merged https://github.com/NixOS/nixpkgs/pull/235072

can you attempt to run this if this works on your system `nix run github:a-kenji/dotfiles/update/onagre#nixosModules.home.onagre`
