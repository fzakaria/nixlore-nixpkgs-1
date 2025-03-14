From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Fri, 14 Mar 2025 17:37:51 +0000
Message-ID: <381867.rc1996004447@nixpkgs.nixlore.dev>
In-Reply-To: <381867.rc1995561099@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev> <381867.rc1995561099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#discussion_r1996004447
X-GitHub-Login: gepbird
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

Yes, thanks for spotting it!
