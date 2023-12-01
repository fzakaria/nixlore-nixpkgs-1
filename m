From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screen: clean up module
Date: Fri, 01 Dec 2023 01:01:27 +0000
Message-ID: <262133.rc1411479810@nixpkgs.nixlore.dev>
In-Reply-To: <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
References: <262133@nixpkgs.nixlore.dev> <262133.patch.f12eabdcbe64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262133#discussion_r1411479810
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/screen.nix b/nixos/modules/programs/screen.nix
> @@ -1,33 +1,41 @@
> [...]
> -  ###### implementation
> -
> -  config = mkIf (cfg.screenrc != "") {
> -    environment.etc.screenrc.text = cfg.screenrc;
> -
> -    environment.systemPackages = [ pkgs.screen ];
> +  config = {
> +    # TODO: Added in 24.05, remove before 24.11

We are already in 24.11
