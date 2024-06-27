From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Thu, 27 Jun 2024 03:49:28 +0000
Message-ID: <317475.rc1656303381@nixpkgs.nixlore.dev>
In-Reply-To: <317475.rc1655635687@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.rc1655635687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1656303381
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,506 @@
> [...]
> +      };
> +      description = ''
> +        The maximum image size.
> +      '';
> +    };
> +  };
> +  globalPapplConfigType = types.submoduleWith {
> +    modules = [

Switched to submoduleWith when troubleshooting a hard-to-pin-down error. I'll switch back.
