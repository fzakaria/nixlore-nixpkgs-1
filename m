From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Stirling 0.33.1 -> 0.43.1 and minor improvments
Date: Wed, 19 Feb 2025 23:23:02 +0000
Message-ID: <380655.rc1962506353@nixpkgs.nixlore.dev>
In-Reply-To: <380655.patch.e2d71006be5b@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev> <380655.patch.e2d71006be5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655#discussion_r1962506353
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -54,7 +75,7 @@ in
>            # See https://github.com/Stirling-Tools/Stirling-PDF/blob/main/src/main/java/stirling/software/SPDF/config/ExternalAppDepConfig.java#L42
>            which
>            unpaper
> -          libreoffice
> +          (libreoffice.override { dbusVerify = false; })

Please add a comment above this so that other people looking at the module know why it's overridden.
