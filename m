From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dix: init at 1.0.0
Date: Wed, 21 May 2025 15:05:52 +0000
Message-ID: <409440.rc2100535040@nixpkgs.nixlore.dev>
In-Reply-To: <409440.patch.1c35b30210a7@nixpkgs.nixlore.dev>
References: <409440@nixpkgs.nixlore.dev> <409440.patch.1c35b30210a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409440#discussion_r2100535040
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/bloxx12/dix";
> +    description = "Blazingly fast tool to diff Nix related things.";

You'll also need to remove the trailing `.`, forgot about this in the first review.
