From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 08:47:53 +0000
Message-ID: <372510.rc1929695428@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929695428
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    '';
> +    homepage = "https://multiqc.info";
> +    changelog = "https://github.com/MultiQC/MultiQC/releases/tag/v${version}/";
> +    license = [ lib.licenses.gpl3Plus ];
> +    maintainers = [ lib.maintainers.apraga ];
> +    mainProgram = "multiqc";
> +    platforms = lib.platforms.unix;
> +

Why this empty line here?
