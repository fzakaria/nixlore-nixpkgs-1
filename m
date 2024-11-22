From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3b: remove, refer users to k3b 24.08 (Qt 6)
Date: Fri, 22 Nov 2024 08:13:59 +0000
Message-ID: <351093.rc1853450882@nixpkgs.nixlore.dev>
In-Reply-To: <351093.rc1835714293@nixpkgs.nixlore.dev>
References: <351093@nixpkgs.nixlore.dev> <351093.rc1835714293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351093#discussion_r1853450882
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
> @@ -23,7 +23,7 @@
>    config = lib.mkIf config.programs.k3b.enable {
>  
>      environment.systemPackages = with pkgs; [
> -      k3b
> +      kdePackages.k3b
>        dvdplusrwtools

I have removed the module using mkRemovedOptionModule.
