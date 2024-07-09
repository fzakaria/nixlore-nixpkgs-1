From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qgroundcontrol: init module
Date: Tue, 09 Jul 2024 20:17:13 +0000
Message-ID: <325880.rc1671188804@nixpkgs.nixlore.dev>
In-Reply-To: <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
References: <325880@nixpkgs.nixlore.dev> <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325880#discussion_r1671188804
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -0,0 +1,55 @@
> +{

Remember to add your module to the module list, else it won't be picked up
