From: "kggx" <kggx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diversion-cli: init at 0.7.195
Date: Thu, 30 Jan 2025 06:04:02 +0000
Message-ID: <372202.rc1935050084@nixpkgs.nixlore.dev>
In-Reply-To: <372202.rc1932869047@nixpkgs.nixlore.dev>
References: <372202@nixpkgs.nixlore.dev> <372202.rc1932869047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372202#discussion_r1935050084
X-GitHub-Login: kggx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diversion-cli/package.nix b/pkgs/by-name/di/diversion-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    export PATH="$out/bin:$PATH"
> +  '';
> +
> +  # nix-shell maintainers/scripts/update.nix --argstr package diversion-cli
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "The official CLI to work with Diversion repositories.";

Fixed in [df01822](https://github.com/NixOS/nixpkgs/pull/372202/commits/df018221d9a4f5f17c5cf2ef33d7e34c948e082d)
