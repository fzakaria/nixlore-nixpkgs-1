From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Mon, 12 May 2025 18:44:39 +0000
Message-ID: <404864.rc2085256215@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.4850c580ab5b@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.4850c580ab5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2085256215
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -865,6 +865,9 @@ in
>          ++ lib.optionals (lib.versionAtLeast version "4.16") [
>            buildPackages.bison
>            buildPackages.flex
> +        ]
> +        ++ lib.optionals (lib.versionAtLeast version "5.10") [
> +          buildPackages.pahole

Can you explain this addition?
