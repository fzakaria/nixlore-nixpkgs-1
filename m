From: "scriptod911" <scriptod911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 11:06:27 +0000
Message-ID: <396271.rc2029842031@nixpkgs.nixlore.dev>
In-Reply-To: <396271.rc2029841393@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.rc2029841393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2029842031
X-GitHub-Login: scriptod911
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

Yes thank you for that find.
