From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Sun, 29 Oct 2023 15:38:38 +0000
Message-ID: <263188.rc1375460620@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375445425@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375445425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375460620
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,75 @@
> [...]
> +    cookie = mkOption {
> +      type = with types; nullOr str;
> +      default = null;
> +      description = "The cookie for the app distributed node.";
> +    };
> +
> +    address = mkOption {
> +      type = with types; nullOr str;

Not since I added defaults.  Removed `nullOr`.
