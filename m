From: "dvcorreia" <dvcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] orthanc-framework: init at 1.12.6, orthanc-plugin-dicomweb: init at 1.18
Date: Fri, 21 Mar 2025 22:21:40 +0000
Message-ID: <391361.rc2008414463@nixpkgs.nixlore.dev>
In-Reply-To: <391361.rc2007208125@nixpkgs.nixlore.dev>
References: <391361@nixpkgs.nixlore.dev> <391361.rc2007208125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391361#discussion_r2008414463
X-GitHub-Login: dvcorreia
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

Yes, sure! I will try to help were I can
