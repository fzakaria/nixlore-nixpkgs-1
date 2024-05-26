From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] probe-rs: 0.23.0 -> 0.24.0; rename
Date: Sun, 26 May 2024 15:05:31 +0000
Message-ID: <314129.rc1615221085@nixpkgs.nixlore.dev>
In-Reply-To: <314129.rc1614346179@nixpkgs.nixlore.dev>
References: <314129@nixpkgs.nixlore.dev> <314129.rc1614346179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314129#discussion_r1615221085
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1039,6 +1039,7 @@ mapAliases ({
>    prismlauncher-qt5 = throw "'prismlauncher-qt5' has been removed from nixpkgs. Please use 'prismlauncher'"; # Added 2024-04-20
>    prismlauncher-qt5-unwrapped = throw "'prismlauncher-qt5-unwrapped' has been removed from nixpkgs. Please use 'prismlauncher-unwrapped'"; # Added 2024-04-20
>    privacyidea = throw "privacyidea has been removed from nixpkgs"; # Added 2023-10-31
> +  probe-rs = throw "probe-rs binaries were moved to the probe-rs-tools package"; # Added 2024-05-23

Makes sense, done!  Thanks for the review.
