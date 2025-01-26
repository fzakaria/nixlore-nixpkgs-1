From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 18:02:01 +0000
Message-ID: <372510.rc1929834508@nixpkgs.nixlore.dev>
In-Reply-To: <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.patch.8fb567c1c20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929834508
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      types-pillow
> +    ];
> +  };
> +
> +  # Some tests run subprocess.run() with "ps" 
> +  nativeBuildInputs = [
> +    procps
> +  ];

Please put this attribute just after the `sourceRoot` attribute.
