From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-sync-client: init at 1.7.0
Date: Tue, 21 May 2024 07:34:26 +0000
Message-ID: <312588.rc1607789501@nixpkgs.nixlore.dev>
In-Reply-To: <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
References: <312588@nixpkgs.nixlore.dev> <312588.patch.34235a8659a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312588#discussion_r1607789501
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefox-sync-client/package.nix b/pkgs/by-name/fi/firefox-sync-client/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorHash = "sha256-Gb+4fxMBgvPB9Ki7zIwscY9l2kJ+tuE1Mc3W08YTfk8=";
> +
> +  meta = with lib; {
> +    description = "A commandline-utility to list/view/edit/delete entries in a firefox-sync account.";
> +    homepage = "https://github.com/Mikescher/firefox-sync-client";
> +    license = licenses.asl20;
> +    maintainers = [ ];

Why not add yourself as a maintainer? We should avoid adding orphaned packages if possible, especially if the package doesn't have an update script
