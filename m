From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Sun, 26 Jan 2025 21:06:22 +0000
Message-ID: <376957.rc1929872625@nixpkgs.nixlore.dev>
In-Reply-To: <376957.patch.845471603aee@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev> <376957.patch.845471603aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#discussion_r1929872625
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/add-determinism/package.nix b/pkgs/by-name/ad/add-determinism/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    zlib
> +  ];
> +
> +  meta = with lib; {
> +    description = "Build postprocessor to reset metadata fields for build reproducibility";
> +    homepage = "https://github.com/keszybz/add-determinism";
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ Emin017 ];

Add @SharzyL please.
