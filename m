From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 19:16:31 +0000
Message-ID: <422096.rc2183600014@nixpkgs.nixlore.dev>
In-Reply-To: <422096.rc2183597632@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.rc2183597632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183600014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
> +
> +  # Disable tests
> +  # Tests fail with error "ERROR Failed to create cache directory", although program works as intended
> +  doCheck = false;
> +
> +  meta = {

You can "amend" an existing commit. See the contribution guidelines that I linked to you for rebase already, I think it's described in the same step.
