From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 17:49:38 +0000
Message-ID: <393448.rc2017299677@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2017218674@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2017218674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2017299677
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  versionCheckHook,
> +}:
> +let
> +  version = "0.3.0";
> +in
> +buildGoModule (finalAttrs: {
> +  pname = "opkssh";
> +  inherit version;

Actually, I changed the file myself the file because there mix of `finalAttrs.version` and `version`.
