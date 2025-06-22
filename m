From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Sun, 22 Jun 2025 16:08:30 +0000
Message-ID: <419020.rc2160392211@nixpkgs.nixlore.dev>
In-Reply-To: <419020.rc2160384685@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.rc2160384685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2160392211
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A color picker for Oklch";
> +    longDescription = ''
> +      A standalone color picker application using the Oklch
> +      colorspace (based on Oklab)
> +    '';
> +    homepage = "https://github.com/eero-lehtinen/oklch-color-picker";

Thanks, added
