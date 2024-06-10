From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio-exporter: remove
Date: Mon, 10 Jun 2024 19:10:02 +0000
Message-ID: <318841.rc1633715409@nixpkgs.nixlore.dev>
In-Reply-To: <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
References: <318841@nixpkgs.nixlore.dev> <318841.patch.43990c54280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318841#discussion_r1633715409
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -849,7 +849,7 @@ mapAliases ({
>    moonlander = throw "'moonlander' has been removed due to it being broken and unmaintained"; # Added 2023-11-26
>    moz-phab = mozphab; # Added 2022-08-09
>    mozart-binary = throw "'mozart-binary' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10
> -  mozart = throw "'mozart' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10
> +    mozart = throw "'mozart' has been renamed to/replaced by 'mozart2-binary'"; # Converted to throw 2023-09-10

this, too
