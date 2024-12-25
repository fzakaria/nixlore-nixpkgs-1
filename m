From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Wed, 25 Dec 2024 04:22:49 +0000
Message-ID: <367248.rc1897092132@nixpkgs.nixlore.dev>
In-Reply-To: <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.patch.f651ab9b7b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r1897092132
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  meta = {
> +    description = "Interferometric imaging package";
> +    longDescription = ''IMAGER is an interferometric imaging package in the GILDAS software, tailored for usage simplicity and efficiency for multi-spectral data sets. IMAGER was developed and optimized to handle large data files. Therefore, IMAGER works mostly on internal buffers and avoids as much as possible saving data to intermediate files. File saving is done ultimately once the data analysis process is complete, which offers an optimum use of the disk bandwidth.'';
> +    homepage = "https://imager.oasu.u-bordeaux.fr";
> +    license = lib.licenses.free;
> +    maintainers = [ lib.maintainers.smaret ];
> +    platforms = lib.platforms.all;

Are you sure? I wouldn't be so certain about that. (Should be linux + darwin, at most unix)
