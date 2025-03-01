From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Stirling 0.33.1 -> 0.43.1 and minor improvments
Date: Sat, 01 Mar 2025 10:25:24 +0000
Message-ID: <380655.rc1976381683@nixpkgs.nixlore.dev>
In-Reply-To: <380655.rc1970820545@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev> <380655.rc1970820545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655#discussion_r1976381683
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
> @@ -40,9 +40,30 @@ in
> [...]
> +        description = "User for running the stirling-pdf service";
> +        group = "stirling-pdf";
> +      };
> +      groups.stirling-pdf = { };
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' - stirling-pdf stirling-pdf - -"

Done
