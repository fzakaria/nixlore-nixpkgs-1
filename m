From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nh-clean: takes 1m on boot
Date: Mon, 28 Apr 2025 09:06:50 +0000
Message-ID: <402401.c2834536676@nixpkgs.nixlore.dev>
In-Reply-To: <402401@nixpkgs.nixlore.dev>
References: <402401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402401#issuecomment-2834536676
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nh` just runs `nix store gc` under the hood (https://github.com/nix-community/nh/blob/master/src/clean.rs#L230-L232), and for me that part was the slowest. Not their issue even
