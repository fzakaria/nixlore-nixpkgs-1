From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: build Pulumi with Go 1.22
Date: Sat, 14 Dec 2024 01:24:25 +0000
Message-ID: <363539.c2542616264@nixpkgs.nixlore.dev>
In-Reply-To: <363539@nixpkgs.nixlore.dev>
References: <363539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363539#issuecomment-2542616264
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand how all the different pulumi packages interact, but this looks like it modifies `pkgs.pulumi-bin`, not `pkgs.pulumi`, which is what #351955 is about? On my `nixos-24.11` system, `pkgs.pulumi-bin` already installs fine without this fix (and `pkgs.pulumi` still doesn't install with it)

(I don't have it *working* because my venv setup is a mess, but the point is it isn't facing the problem in #351955)
