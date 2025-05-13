From: "Sporif" <Sporif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: AppArmor enabled but not found by Podman
Date: Tue, 13 May 2025 07:15:15 +0000
Message-ID: <382383.c2875324892@nixpkgs.nixlore.dev>
In-Reply-To: <382383@nixpkgs.nixlore.dev>
References: <382383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382383#issuecomment-2875324892
X-GitHub-Login: Sporif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `virtualisation.podman.extraPackages = pkgs.apparmor-parser` fixes it for me.
