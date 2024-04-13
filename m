From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscalesd: init at 0.3.0
Date: Sat, 13 Apr 2024 22:04:34 +0000
Message-ID: <303911.rc1564280060@nixpkgs.nixlore.dev>
In-Reply-To: <303911.patch.ed14b42efd1f@nixpkgs.nixlore.dev>
References: <303911@nixpkgs.nixlore.dev> <303911.patch.ed14b42efd1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303911#discussion_r1564280060
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscalesd/package.nix b/pkgs/by-name/ta/tailscalesd/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "tailscalesd";
> +    rev = "v${version}";
> +    hash = "sha256-OcvLVsPtAIaGTxk5SKNme0+i0PsDc8uY/sDcM/L5yqU=";
> +  };
> +
> +  vendorHash = "sha256-cBHAo2RL7Q6TJbv1QYrescMFwbSUnGlOmTqqt8CZ/qc=";
> +
> +  meta = {

maybe add the changelog here?
