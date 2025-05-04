From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fzf-tab-completion: init at 0-unstable-2026-01-31
Date: Sun, 04 May 2025 11:14:17 +0000
Message-ID: <403580.rc2072588535@nixpkgs.nixlore.dev>
In-Reply-To: <403580.patch.cc15e8e46a43@nixpkgs.nixlore.dev>
References: <403580@nixpkgs.nixlore.dev> <403580.patch.cc15e8e46a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403580#discussion_r2072588535
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-tab-completion/package.nix b/pkgs/by-name/fz/fzf-tab-completion/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version=branch" ];
> +  };
> +
> +  meta = {
> +    description = "Tab completion using fzf";
> +    homepage = "https://github.com/lincheney/fzf-tab-completion";
> +    license = lib.licenses.gpl3;

This needs to be either `gpl3Only` or `gpl3Plus`
