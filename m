From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Mon, 30 Oct 2023 12:39:51 +0000
Message-ID: <263188.rc1376148591@nixpkgs.nixlore.dev>
In-Reply-To: <263188.rc1375445384@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.rc1375445384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1376148591
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,75 @@
> [...]
> +        The address to start the web application on.  Must be a valid IPv4 or
> +        IPv6 address.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enableUserService {
> +    systemd.user.services.livebook = {

Ok.  I've added the comment to the Nix service file.
