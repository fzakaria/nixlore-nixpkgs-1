From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Sun, 29 Jun 2025 14:35:55 +0000
Message-ID: <420974.rc2173780992@nixpkgs.nixlore.dev>
In-Reply-To: <420974.rc2173780536@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev> <420974.rc2173780536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2173780992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -159,6 +159,13 @@ lib.makeExtensible (
>              patch-monitorfdhup
>            ];
>            self_attribute_name = "nix_2_3";
> +          knownVulnerabilities = [

Added.
