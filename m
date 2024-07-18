From: "gitwah" <gitwah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Thu, 18 Jul 2024 20:08:04 +0000
Message-ID: <273280.c2237474062@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-2237474062
X-GitHub-Login: gitwah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a Canon N670U (also covered by `plustek`) I ran into the same issue and resolved it with @nh2's workaround https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1848875571. Proper fix would be highly appreciated though.
