From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 05 Jul 2025 11:15:26 +0000
Message-ID: <420680.rc2187106778@nixpkgs.nixlore.dev>
In-Reply-To: <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2187106778
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  doCheck = false;
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command line tool that gives developers access to everything Avalanche";
> +    homepage = "https://github.com/ava-labs/avalanche-cli";
> +    changelog = "https://github.com/ava-labs/avalanche-cli/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.unfree;

can be lib.licenses.unfreeRedistributable
