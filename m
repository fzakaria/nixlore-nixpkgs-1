From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 00:36:46 +0000
Message-ID: <401003.c2832825916@nixpkgs.nixlore.dev>
In-Reply-To: <401003@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#issuecomment-2832825916
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I added the update script. Is there a way to test it?

you can run `nix-shell -p nix-update --run "nix-update snander"`, which is what `nix-update-script` does automatically.
