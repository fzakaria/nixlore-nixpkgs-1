From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Wed, 09 Apr 2025 12:51:31 +0000
Message-ID: <397316.rc2035304828@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2034962932@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2034962932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2035304828
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,6 +7,19 @@
>  let
> 
>    cfg = config.services.postsrsd;
> +  runtimeDirectoryName = "postsrsd";
> +  runtimeDirectory = "/run/postsrsd";
> +  # <<< TODO: follow RFC 42, need a libconfuse format first >>>

No support yet, see `pkgs/pkgs-lib/formats.nix`.
