From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Fri, 26 Dec 2025 19:12:12 +0000
Message-ID: <332296.rc2648574591@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc2641687032@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc2641687032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r2648574591
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,266 @@
> [...]
> +          RestrictSUIDSGID = true;
> +          RestrictNamespaces = true;
> +          SystemCallArchitectures = "native";
> +          RestrictAddressFamilies = [
> +            "AF_INET"
> +            "AF_INET6"
> +          ];
> +          CapabilityBoundingSet = "";

Thanks for testing! I've tested and updated the otbr-web service.
