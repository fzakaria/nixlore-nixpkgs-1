From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 11:01:55 +0000
Message-ID: <396271.rc2029841393@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029841393
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +  version = "6.19.0";
> +
> +  # NOTE: Fetches from a `/latest/` URL. If upstream updates the file at
> +  # this URL *for this version*, the hash will need updating.
> +  # A stable, versioned URL (e.g., .../6.19.0/freedownloadmanager.deb)
> +  # would be preferable if found upstream.
> +  src = fetchurl {
> +    url = "https://files2.freedownloadmanager.org/6/latest/freedownloadmanager.deb";

Yup, I discussed that [here](https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780656578), to be fair, this URL wasn't easy to find as only the AUR seems to use that according to repology. (if you know repology exists it's a question of a couple minutes but ok)
