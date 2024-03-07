From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Thu, 07 Mar 2024 11:24:42 +0000
Message-ID: <293058.rc1515998544@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.2c1ea03a1432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515998544
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    substituteInPlace $out/share/openxr/1/openxr_wivrn.json --replace "../../../" "../../../../.."
> +  '';
> +
> +  meta = with lib; {
> +    description = "An OpenXR streaming application to a standalone headset";
> +    homepage = "https://github.com/Meumeu/WiVRn/";
> +    changelog = "https://github.com/Meumeu/WiVRn/releases/tag/v${version}";
> +    license = licenses.gpl3;

use gpl3Plus or gpl3Only as per upstream
