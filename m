From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 03 Mar 2024 22:11:17 +0000
Message-ID: <293058.rc1510411130@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1510405337@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1510405337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1510411130
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,122 @@
> [...]
> +          runtime in a writable XDG_CONFIG_DIRS location like `~/.config`.
> +        '';
> +        default = false;
> +        example = true;
> +      };
> +
> +      highPriority = mkEnableOption "high priority capability for wivrn-server"
> +        // mkOption { default = true; };

It complained about not being able to raise priority before I added that.
