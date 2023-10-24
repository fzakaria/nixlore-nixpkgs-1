From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:56:03 +0000
Message-ID: <263188.rc1370801060@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1370754275@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1370754275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370801060
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +    enableUserService = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Whether to enable a user service for Livebook.  This implies
> +        `installUserService`.
> +      '';
> +    };

Seems like I had a typo :flushed:
