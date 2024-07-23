From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] clevis: 19 -> 20
Date: Tue, 23 Jul 2024 15:09:37 +0000
Message-ID: <294314.rc1688241047@nixpkgs.nixlore.dev>
In-Reply-To: <294314.rc1687549870@nixpkgs.nixlore.dev>
References: <294314@nixpkgs.nixlore.dev> <294314.rc1687549870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294314#discussion_r1688241047
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clevis/package.nix b/pkgs/by-name/cl/clevis/package.nix
> @@ -1,6 +1,6 @@
>  {
>    lib,
> -  asciidoc,
> +  asciidoc-full,

The `by-name` migration should not change the API. Ideally it should be as simple as renaming the files and deleting the reference on all-packages.nix

This way we can have some confidence on future bisections.
