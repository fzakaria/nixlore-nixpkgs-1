From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: adjust meta descriptions to avoid definite or indefinite articles
Date: Thu, 05 Jun 2025 00:00:02 +0000
Message-ID: <414083.rc2127638399@nixpkgs.nixlore.dev>
In-Reply-To: <414083@nixpkgs.nixlore.dev>
References: <414083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414083#discussion_r2127638399
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certinfo-go/package.nix b/pkgs/by-name/ce/certinfo-go/package.nix
> @@ -28,7 +28,7 @@ buildGoModule rec {
>    meta = {
>      changelog = "https://github.com/paepckehh/certinfo/releases/tag/v${version}";
>      homepage = "https://paepcke.de/certinfo";
> -    description = "Tool to analyze and troubleshoot x.509 & ssh certificates, encoded keys, ...";
> +    description = "Tool to analyze and troubleshoot x.509 & ssh certificates, encoded keys, ..";

This one strikes me as scripted, perhaps add an exclusion for trailing ellipses?
