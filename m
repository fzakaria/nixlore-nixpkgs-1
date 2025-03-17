From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/snips-sh: init
Date: Mon, 17 Mar 2025 15:17:35 +0000
Message-ID: <390655.rc1998993865@nixpkgs.nixlore.dev>
In-Reply-To: <390655.patch.3ad01858c5e0@nixpkgs.nixlore.dev>
References: <390655@nixpkgs.nixlore.dev> <390655.patch.3ad01858c5e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390655#discussion_r1998993865
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snips-sh.nix b/nixos/modules/services/web-apps/snips-sh.nix
> @@ -0,0 +1,156 @@
> [...]
> +    package = mkPackageOption pkgs "snips-sh" {
> +      example = "pkgs.snips-sh.override {withTensorflow = true;}";
> +    };
> +
> +    stateDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/snips-sh";
> +      description = "The state directory of the service";

Other option descriptions have a period at the one, perhaps this one should have one as well.
