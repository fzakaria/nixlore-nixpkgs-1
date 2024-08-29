From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Thu, 29 Aug 2024 10:58:51 +0000
Message-ID: <337521.rc1735996305@nixpkgs.nixlore.dev>
In-Reply-To: <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1735996305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/documenso/default.nix b/pkgs/applications/office/documenso/default.nix
> @@ -23,7 +23,7 @@ buildNpmPackage {
>      # packages installed with the lockfile.
>      # This generates a prisma version incompatibility warning and is a kludge
>      # until the upstream package-lock is modified.
> -    ${nodePackages.prisma}/bin/prisma generate
> +    ${prisma}/bin/prisma generate

Shouldn't this be in nativeBuildInputs?
