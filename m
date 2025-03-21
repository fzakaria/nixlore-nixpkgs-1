From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] orthanc-framework: init at 1.12.6, orthanc-plugin-dicomweb: init at 1.18
Date: Fri, 21 Mar 2025 09:45:00 +0000
Message-ID: <391361.rc2007208125@nixpkgs.nixlore.dev>
In-Reply-To: <391361.patch.b49b2351a30f@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev> <391361.patch.b49b2351a30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361#discussion_r2007208125
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Plugin that extends Orthanc with support for the DICOMweb protocols";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [
> +      drupol
> +      dvcorreia

@dvcorreia is it OK to add you as maintainer here?
