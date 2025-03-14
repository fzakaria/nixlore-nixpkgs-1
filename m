From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Fri, 14 Mar 2025 13:21:28 +0000
Message-ID: <381867.rc1995561099@nixpkgs.nixlore.dev>
In-Reply-To: <381867.patch.01be6580d38c@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev> <381867.patch.01be6580d38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#discussion_r1995561099
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pocket-id.nix b/nixos/modules/services/security/pocket-id.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +        This can be used to securely store tokens and secrets outside of the world-readable Nix store.
> +
> +        Example contents of the file:
> +        MAXMIND_LICENSE_KEY=your-license-key
> +      '';
> +      default = "/dev/null";
> +      example = "/var/lib/secrets/pocket-id/";

This should be a file not a directory, right? Should that trailing slash be removed?
