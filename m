From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 13 Dec 2023 13:11:22 +0000
Message-ID: <271885.rc1425335063@nixpkgs.nixlore.dev>
In-Reply-To: <271885.rc1425158219@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.rc1425158219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1425335063
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +      watchdog
> +      webauthn
> +      websockets
> +      wsproto
> +      xmlsec
> +      zxcvbn
> +      jsonpatch
> +    ] ++ [

This is necessary because codespell is also in `python3.pkgs` but throws an error saying it moved to the toplevel
