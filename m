From: "moleculezz" <moleculezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber extraConfig & extraPackages doesn't seem to be working
Date: Thu, 23 May 2024 19:05:45 +0000
Message-ID: <314029.c2127847395@nixpkgs.nixlore.dev>
In-Reply-To: <314029@nixpkgs.nixlore.dev>
References: <314029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314029#issuecomment-2127847395
X-GitHub-Login: moleculezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, I understand now. The XDG_DATA_DIRS points directly to the `/nix/store`. 
That solved it.
Thanks!
