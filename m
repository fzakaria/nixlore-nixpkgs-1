From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 04:02:03 +0000
Message-ID: <332296.rc1808074383@nixpkgs.nixlore.dev>
In-Reply-To: <332296.rc1807984774@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.rc1807984774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1808074383
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,216 @@
> [...]
> +      description = "The network interface to create for thread packets";
> +    };
> +
> +    logLevel = lib.mkOption {
> +      type = lib.types.int;
> +      default = 3;
> +      description = ''
> +        The logging level to use:

Do you mean for the enumeration? Let me know if what I've changed is what you had in mind.
