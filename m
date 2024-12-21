From: "kraanzu" <kraanzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit-extras: init at 0.2.0
Date: Sat, 21 Dec 2024 15:21:42 +0000
Message-ID: <367067.rc1894645527@nixpkgs.nixlore.dev>
In-Reply-To: <367067.rc1894642857@nixpkgs.nixlore.dev>
References: <367067@nixpkgs.nixlore.dev> <367067.rc1894642857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367067#discussion_r1894645527
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    attrPath = "dooit-extras";
> +  };
> +
> +  meta = with lib; {
> +    description = "Extra Utilities for Dooit";
> +    homepage = "https://github.com/dooit-org/dooit-extras";
> +    changelog = "https://github.com/dooit-org/dooit-extras/blob/v${version}/CHANGELOG.md";

This also needs to be reverted back because of the [ver paramater](https://github.com/NixOS/nixpkgs/pull/367067#discussion_r1894645406)
