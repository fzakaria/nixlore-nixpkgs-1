From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] models-dev: init at 0-unstable-2025-07-14
Date: Mon, 14 Jul 2025 10:29:02 +0000
Message-ID: <424373.rc2204507523@nixpkgs.nixlore.dev>
In-Reply-To: <424373.rc2204505620@nixpkgs.nixlore.dev>
References: <424373@nixpkgs.nixlore.dev> <424373.rc2204505620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424373#discussion_r2204507523
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Comprehensive open-source database of AI model specifications, pricing, and capabilities.";

Ah, thanks didn't see that.
