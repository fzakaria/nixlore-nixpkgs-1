From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copilot-language-server: refactor to use GitHub release
Date: Sun, 09 Mar 2025 16:49:28 +0000
Message-ID: <388201.rc1986368647@nixpkgs.nixlore.dev>
In-Reply-To: <388201.patch.914349126505@nixpkgs.nixlore.dev>
References: <388201@nixpkgs.nixlore.dev> <388201.patch.914349126505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388201#discussion_r1986368647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/copilot-language-server/package.nix b/pkgs/by-name/co/copilot-language-server/package.nix
> @@ -41,9 +62,13 @@ buildNpmPackage rec {
> [...]
> +      "aarch64-linux"
>        "x86_64-darwin"
>        "aarch64-darwin"
>      ];
> -    maintainers = with lib.maintainers; [ arunoruto ];
> +    maintainers = with lib.maintainers; [
> +      arunoruto
> +      wattmto

Can you change the `maintainers` attribute in a separate commit please?
