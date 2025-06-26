From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jqjq: init at 0-unstable-2025-06-02
Date: Thu, 26 Jun 2025 04:17:43 +0000
Message-ID: <420108.rc2168069397@nixpkgs.nixlore.dev>
In-Reply-To: <420108.patch.dfdc2ee42f3d@nixpkgs.nixlore.dev>
References: <420108@nixpkgs.nixlore.dev> <420108.patch.dfdc2ee42f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420108#discussion_r2168069397
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jq/jqjq/package.nix b/pkgs/by-name/jq/jqjq/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  installCheckPhase = ''
> +    "$out/bin/jqjq" --help
> +  '';
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
> +
> +  meta = {
> +    description = "jq implementation in jq";

I've seen no indication that this is correct in any jq documentation.
